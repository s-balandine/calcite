// Custom Shiny binding for calcite-dropzone
// On file selection/drop the client asks the server for a dynamic upload
// endpoint (via the "calcite.dropzone" input handler + session$registerDataObj),
// then POSTs the file in binary chunks using File.slice() + fetch(). Each chunk
// is appended server-side with writeBin(); once done, input$<id> holds the
// assembled file metadata ({name, size, type, path}).
(function () {

  // Choose a Calcite icon based on the MIME type / extension of the file
  const iconForFile = function (file) {
    const name = (file && file.name ? file.name : "").toLowerCase();
    const mime = (file && file.type ? file.type : "").toLowerCase();
    const ext = name.indexOf(".") >= 0 ? name.split(".").pop() : "";

    if (
      mime === "text/csv" ||
      ext === "csv" ||
      ext === "tsv" ||
      ext === "txt" ||
      mime.indexOf("text/") === 0
    ) {
      return "file-csv";
    }
    if (
      mime.indexOf("image/") === 0 ||
      ["png", "jpg", "jpeg", "gif", "bmp", "webp", "svg", "tif", "tiff"].includes(ext)
    ) {
      return "image";
    }
    if (
      mime.indexOf("video/") === 0 ||
      ["mp4", "mov", "avi", "mkv", "webm"].includes(ext)
    ) {
      return "video";
    }
    if (
      mime.indexOf("audio/") === 0 ||
      ["mp3", "wav", "ogg", "flac", "aac"].includes(ext)
    ) {
      return "audio";
    }
    if (
      mime === "application/pdf" ||
      ext === "pdf"
    ) {
      return "file-pdf-data";
    }
    if (
      ext === "zip" ||
      ext === "gz" ||
      ext === "tar" ||
      ext === "rar" ||
      ext === "7z"
    ) {
      return "file-archive";
    }
    if (
      ext === "json" ||
      ext === "geojson" ||
      ext === "xml" ||
      ext === "yaml" ||
      ext === "yml"
    ) {
      return "file-code";
    }
    if (
      ext === "xlsx" ||
      ext === "xls" ||
      ext === "ods"
    ) {
      return "file-spreadsheet";
    }
    return "file";
  };

  const ensureInstance = function (el) {
    if (el._dropzoneInstance) {
      return el._dropzoneInstance;
    }

    const fileInput = el.querySelector('input[type="file"]');
    const iconEl = el.querySelector("calcite-icon");
    const titleEl = el.querySelector(".calcite-dz-title");
    const subtitleEl = el.querySelector(".calcite-dz-subtitle");
    const progressArea = el.querySelector(".calcite-dz-progress-area");
    const progressBar = el.querySelector("calcite-progress");
    const cancelBtn = el.querySelector('calcite-button[data-role="cancel"]');

    const instance = {
      el: el,
      fileInput: fileInput,
      iconEl: iconEl,
      titleEl: titleEl,
      subtitleEl: subtitleEl,
      progressArea: progressArea,
      progressBar: progressBar,
      cancelBtn: cancelBtn,
      currentFile: null,
      isCancelled: false,
      abortController: null,
      uploadUrl: null,
      urlTimer: null,
      chunkSize: 1024 * 1024,
      maxRetries: 3,
      retryCount: 0,

      resetToIdle: function (icon, title, subtitle) {
        this.currentFile = null;
        this.isCancelled = true;
        this.uploadUrl = null;
        this.retryCount = 0;
        if (this.urlTimer) {
          clearTimeout(this.urlTimer);
          this.urlTimer = null;
        }
        if (this.abortController) {
          try {
            this.abortController.abort();
          } catch (e) {}
          this.abortController = null;
        }
        if (this.fileInput) this.fileInput.value = "";
        this.el.classList.remove(
          "dz-uploading",
          "dz-dragover",
          "dz-valid",
          "dz-invalid",
          "dz-warning",
        );
        if (this.iconEl) this.iconEl.setAttribute("icon", icon);
        if (this.cancelBtn) this.cancelBtn.style.display = "none";
        if (this.progressArea) this.progressArea.style.display = "none";
        if (this.titleEl) this.titleEl.textContent = title;
        if (this.subtitleEl) this.subtitleEl.textContent = subtitle;
      },

      setProgress: function (fraction) {
        if (!this.progressBar) return;
        const percent = Math.max(0, Math.min(100, Math.round(fraction * 100)));
        // calcite-progress displays `value` on a 0..100 scale (100 = 100%).
        this.progressBar.value = percent;
        this.progressBar.setAttribute("value", String(percent));
        this.progressBar.setAttribute("text", percent + " %");
      },

      startUpload: function (file) {
        this.currentFile = file;
        this.isCancelled = false;
        this.uploadUrl = null;
        this.abortController = null;
        this.retryCount = 0;
        if (this.urlTimer) {
          clearTimeout(this.urlTimer);
          this.urlTimer = null;
        }

        this.el.classList.remove("dz-valid", "dz-invalid", "dz-warning");
        this.el.classList.add("dz-uploading");
        if (this.iconEl) this.iconEl.setAttribute("icon", iconForFile(file));
        if (this.progressArea) this.progressArea.style.display = "block";
        if (this.cancelBtn) this.cancelBtn.style.display = "inline-block";

        if (this.progressBar) {
          this.progressBar.setAttribute("type", "determinate");
        }
        this.setProgress(0);

        if (this.titleEl) this.titleEl.textContent = file.name;
        if (this.subtitleEl) {
          this.subtitleEl.textContent =
            "Taille : " + (file.size / (1024 * 1024)).toFixed(2) + " Mo";
        }

        // Ask the server for a dynamic upload endpoint (registerDataObj).
        // It answers via the "calcite-dropzone-url-<id>" custom message, which
        // stores uploadUrl on this instance and calls beginChunkedUpload().
        const self = this;
        this.urlTimer = setTimeout(function () {
          if (self.isCancelled || !self.currentFile || self.uploadUrl) return;
          if (window.console && window.console.error) {
            console.error("[calcite-dropzone] no upload URL received (timeout)");
          }
          self.onUploadFailed();
        }, 15000);

        Shiny.setInputValue(
          this.el.id + ":calcite.dropzone",
          {
            action: "init",
            name: file.name,
            size: file.size,
            type: file.type,
          },
          { priority: "event" },
        );
      },

      // Sequentially POSTs the file in binary chunks using File.slice() and
      // fetch(). Each chunk is appended server-side with writeBin(); the
      // X-Chunk-Index header lets the receiver enforce ordering.
      beginChunkedUpload: function () {
        const self = this;
        const file = this.currentFile;
        if (!file || !this.uploadUrl) return;

        const chunkSize = this.chunkSize || 1024 * 1024;
        const totalChunks = Math.max(1, Math.ceil(file.size / chunkSize));
        let index = 0;
        let sentBytes = 0;

        const sendNext = function () {
          if (self.isCancelled || !self.currentFile) return;

          if (index >= totalChunks) {
            self.setProgress(1);
            // Tell the server every chunk is on disk; input$<id> then holds
            // the assembled file metadata (name, size, type, path).
            Shiny.setInputValue(
              self.el.id + ":calcite.dropzone",
              { action: "done" },
              { priority: "event" },
            );
            self.onUploadComplete(file);
            return;
          }

          const start = index * chunkSize;
          const end = Math.min(file.size, start + chunkSize);
          const slice = file.slice(start, end);

          // Keep the bar in sync with the index we are actually sending.
          if (file.size > 0) {
            self.setProgress(Math.min(start, file.size) / file.size);
          }

          self.abortController = new AbortController();

          // Resolve the (possibly relative) dynamic endpoint against the app
          // root so it works regardless of the current page location.
          let url = self.uploadUrl;
          try {
            url = new URL(self.uploadUrl, window.location.origin + "/").href;
          } catch (e) {
            url = self.uploadUrl;
          }

          fetch(url, {
            method: "POST",
            headers: {
              "Content-Type": "application/octet-stream",
              "X-Chunk-Index": String(index),
            },
            body: slice,
            signal: self.abortController.signal,
          })
            .then(function (resp) {
              if (resp.status === 409) {
                // Out-of-order: the server tells us which index it expects.
                return resp.text().then(function (t) {
                  let expected = index;
                  try {
                    const parsed = JSON.parse(t);
                    if (parsed && typeof parsed.expected === "number") {
                      expected = parsed.expected;
                    }
                  } catch (e) {}
                  return { kind: "desync", expected: expected };
                });
              }
              if (!resp.ok) {
                // 5xx and other server errors are retryable.
                return { kind: "error", status: resp.status };
              }
              return resp.text().then(function (text) {
                if (text && text.indexOf('"ok":false') !== -1) {
                  return { kind: "error", status: resp.status };
                }
                return { kind: "ok" };
              });
            })
            .then(function (result) {
              if (self.isCancelled) return;
              self.abortController = null;

              if (result.kind === "ok") {
                self.retryCount = 0;
                sentBytes = Math.min(file.size, end);
                if (file.size > 0) self.setProgress(sentBytes / file.size);
                index += 1;
                sendNext();
                return;
              }

              if (result.kind === "desync") {
                // Rewind to the index the server expects and continue.
                if (self.retryCount >= self.maxRetries) {
                  if (window.console && window.console.error) {
                    console.error("[calcite-dropzone] too many desyncs");
                  }
                  self.onUploadFailed();
                  return;
                }
                self.retryCount += 1;
                index = Math.max(0, Math.min(totalChunks - 1, result.expected));
                sendNext();
                return;
              }

              // kind === "error": retry the same chunk a few times.
              if (self.retryCount < self.maxRetries) {
                self.retryCount += 1;
                setTimeout(sendNext, 1500);
                return;
              }
              if (window.console && window.console.error) {
                console.error("[calcite-dropzone] upload failed, status", result.status);
              }
              self.onUploadFailed();
            })
            .catch(function (err) {
              if (self.isCancelled) return;
              self.abortController = null;
              if (window.console && window.console.error) {
                console.error("[calcite-dropzone] upload error:", err, url);
              }
              if (self.retryCount < self.maxRetries) {
                self.retryCount += 1;
                setTimeout(sendNext, 1500);
                return;
              }
              self.onUploadFailed();
            });
        };

        sendNext();
      },

      onUploadComplete: function (file) {
        this.setProgress(1);
        this.currentFile = null;
        this.el.classList.remove("dz-uploading", "dz-invalid", "dz-warning");
        this.el.classList.add("dz-valid");
        if (this.iconEl) this.iconEl.setAttribute("icon", "check-circle");
        if (this.cancelBtn) this.cancelBtn.style.display = "none";
        if (this.titleEl) {
          this.titleEl.textContent = "Importation terminée : " + file.name;
        }
        if (this.subtitleEl) {
          this.subtitleEl.textContent =
            "Glissez un nouveau fichier pour remplacer";
        }
      },

      onUploadFailed: function () {
        this.resetToIdle(
          "exclamation-mark-triangle",
          "Échec du transfert",
          "Cliquez ou glissez un fichier pour réessayer",
        );
        this.el.classList.add("dz-invalid");
      },

      cancel: function () {
        if (!this.currentFile) return;

        // Notify the server first so it removes the partial temp file.
        Shiny.setInputValue(
          this.el.id + ":calcite.dropzone",
          { action: "cancel" },
          { priority: "event" },
        );

        this.resetToIdle(
          "upload-to",
          "Transfert annulé",
          "Cliquez ou glissez un fichier pour recommencer",
        );
        this.el.classList.add("dz-warning");
      },
    };

    // Click on the zone opens the native file picker
    el.addEventListener("click", function (e) {
      if (e.target.closest('calcite-button[data-role="cancel"]')) return;
      if (instance.currentFile !== null) return;
      if (fileInput) fileInput.click();
    });

    el.addEventListener("dragover", function (e) {
      e.preventDefault();
      if (!instance.currentFile) el.classList.add("dz-dragover");
    });
    el.addEventListener("dragleave", function () {
      el.classList.remove("dz-dragover");
    });
    el.addEventListener("drop", function (e) {
      e.preventDefault();
      el.classList.remove("dz-dragover");
      if (
        !instance.currentFile &&
        e.dataTransfer &&
        e.dataTransfer.files.length
      ) {
        instance.startUpload(e.dataTransfer.files[0]);
      }
    });

    if (fileInput) {
      fileInput.addEventListener("change", function (e) {
        if (!instance.currentFile && e.target.files.length) {
          instance.startUpload(e.target.files[0]);
        }
      });
    }

    if (cancelBtn) {
      cancelBtn.addEventListener("click", function (e) {
        e.stopPropagation();
        instance.cancel();
      });
    }

    // The server answers the "init" event with a dynamic upload URL via the
    // "calcite-dropzone-url-<id>" custom message. Store it and start sending
    // the file in binary chunks (File.slice + fetch).
    if (!el._dzUrlHandlerRegistered && window.Shiny && Shiny.addCustomMessageHandler) {
      el._dzUrlHandlerRegistered = true;
      Shiny.addCustomMessageHandler(
        "calcite-dropzone-url-" + el.id,
        function (msg) {
          if (!instance.currentFile) return;
          if (instance.urlTimer) {
            clearTimeout(instance.urlTimer);
            instance.urlTimer = null;
          }
          instance.uploadUrl = msg && msg.url;
          if (msg && msg.chunkSize) instance.chunkSize = msg.chunkSize;
          instance.retryCount = 0;
          instance.beginChunkedUpload();
        },
      );
    }

    el._dropzoneInstance = instance;
    return instance;
  };

  // Initialise every dropzone present in the DOM. Name is kept for parity
  // with the standalone prototype and to allow manual re-initialisation.
  const initDropzone = function (el) {
    if (!el || !el.id) return;
    ensureInstance(el);
  };

  const initAllDropzones = function () {
    document
      .querySelectorAll(".calcite-dz-zone")
      .forEach(function (el) {
        initDropzone(el);
      });
  };

  // Register a message handler for server-side resets (update_calcite)
  const registerResetHandler = function () {
    if (!window.Shiny || !Shiny.addCustomMessageHandler) return;

    Shiny.addCustomMessageHandler("calciteDropzoneReset", function (msg) {
      if (!msg || !msg.id) return;
      const el = document.getElementById(msg.id);
      if (!el) return;
      const instance = ensureInstance(el);
      instance.resetToIdle(
        "upload-to",
        msg.label || "Glissez un fichier ici",
        "Glissez un nouveau fichier pour remplacer",
      );
    });
  };

  // Initialise immediately and again whenever Shiny finishes connecting or
  // re-renders a module UI (e.g. uiOutput / insertUI).
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", initAllDropzones);
  } else {
    initAllDropzones();
  }

  // Shiny and jQuery may not be loaded yet when this script executes.
  // Guard against jQuery being unavailable so a ReferenceError here does not
  // prevent the reset handler and re-init hooks from being registered.
  if (window.jQuery && window.Shiny) {
    $(function () {
      registerResetHandler();
      initAllDropzones();

      $(document).on("shiny:connected", initAllDropzones);
      $(document).on("shiny:value", function () {
        // Deferred: let Shiny insert the new DOM before we look for dropzones
        setTimeout(initAllDropzones, 0);
      });
    });
  }

  // Expose for manual use and for the HTML script tag emitted by the UI
  window.initCalciteDropzone = initDropzone;
  window.initAllCalciteDropzones = initAllDropzones;

  // Fallback: if the dropzone's container is re-rendered, re-initialise
  if (window.MutationObserver) {
    const observer = new MutationObserver(function () {
      initAllDropzones();
    });
    if (document.body) {
      observer.observe(document.body, { childList: true, subtree: true });
    } else {
      document.addEventListener("DOMContentLoaded", function () {
        observer.observe(document.body, { childList: true, subtree: true });
      });
    }
  }
})();
