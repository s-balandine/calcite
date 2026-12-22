// Custom Shiny input binding for calcite-dropzone
// Transfers a file to the server in sequential chunks (default 1 Mo) to
// support files larger than the standard Shiny upload limit.
(function () {
  const CHUNK_SIZE = 1024 * 1024; // 1 Mo per chunk
  const MAX_RETRIES = 3;
  const WATCHDOG_TIMEOUT = 10000;
  const RETRY_DELAY = 1500;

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
    const messageEl = document.getElementById(el.id + "-message");

    // Shiny input names for a module: NS(id)("dropzone_chunk") produces
    // "<namespace>-dropzone_chunk", i.e. el.id + "_chunk" (underscore, NOT
    // a dash) -- otherwise input$dropzone_chunk is never fed on the server.
    const chunkInputId = el.id + "_chunk";
    const cancelInputId = el.id + "_cancel";
    // The ack handler name is free-form (used with addCustomMessageHandler)
    const ackEventName = el.id + "_ack";

    const instance = {
      el: el,
      fileInput: fileInput,
      iconEl: iconEl,
      titleEl: titleEl,
      subtitleEl: subtitleEl,
      progressArea: progressArea,
      progressBar: progressBar,
      cancelBtn: cancelBtn,
      messageEl: messageEl,
      ackEventName: ackEventName,
      chunkInputId: chunkInputId,
      cancelInputId: cancelInputId,
      currentFile: null,
      offset: 0,
      chunkIndex: 0,
      totalChunks: 0,
      isCancelled: false,
      retryCount: 0,
      watchdogTimer: null,

      showMessage: function (status, icon, text) {
        if (!this.messageEl) return;
        this.messageEl.setAttribute("status", status);
        this.messageEl.setAttribute("icon", icon);
        this.messageEl.textContent = text;
        this.messageEl.style.display = "block";
      },

      hideMessage: function () {
        if (!this.messageEl) return;
        this.messageEl.style.display = "none";
      },

      resetToIdle: function (icon, title, subtitle) {
        this.currentFile = null;
        this.isCancelled = true;
        clearTimeout(this.watchdogTimer);
        if (this.fileInput) this.fileInput.value = "";
        this.el.classList.remove("dz-uploading", "dz-dragover");
        if (this.iconEl) this.iconEl.setAttribute("icon", icon);
        if (this.cancelBtn) this.cancelBtn.style.display = "none";
        if (this.progressArea) this.progressArea.style.display = "none";
        if (this.titleEl) this.titleEl.textContent = title;
        if (this.subtitleEl) this.subtitleEl.textContent = subtitle;
      },

      startUpload: function (file) {
        this.currentFile = file;
        this.offset = 0;
        this.chunkIndex = 0;
        this.totalChunks = Math.ceil(file.size / CHUNK_SIZE);
        this.isCancelled = false;
        this.retryCount = 0;

        this.hideMessage();
        this.el.classList.add("dz-uploading");
        if (this.iconEl) this.iconEl.setAttribute("icon", iconForFile(file));
        if (this.progressArea) this.progressArea.style.display = "block";
        if (this.cancelBtn) this.cancelBtn.style.display = "inline-block";

        if (this.progressBar) {
          this.progressBar.setAttribute("type", "determinate");
          this.progressBar.value = 0;
          this.progressBar.setAttribute("value", "0");
          this.progressBar.setAttribute("text", "0 %");
        }

        if (this.titleEl) this.titleEl.textContent = file.name;
        if (this.subtitleEl) {
          this.subtitleEl.textContent =
            "Taille : " + (file.size / (1024 * 1024)).toFixed(2) + " Mo";
        }

        this.sendCurrentChunk();
      },

      sendCurrentChunk: function () {
        if (
          !this.currentFile ||
          this.isCancelled ||
          this.offset >= this.currentFile.size
        ) {
          return;
        }

        const slice = this.currentFile.slice(
          this.offset,
          this.offset + CHUNK_SIZE,
        );
        const reader = new FileReader();
        const self = this;

        reader.onload = function (e) {
          if (self.isCancelled) return;
          const base64Data = e.target.result.split(",")[1];
          const isLast = self.chunkIndex + 1 >= self.totalChunks;

          clearTimeout(self.watchdogTimer);
          self.watchdogTimer = setTimeout(
            () => self.handleNetworkRetry(),
            WATCHDOG_TIMEOUT,
          );

          if (window.console && window.console.debug) {
            console.debug(
              "[calcite-dropzone] sending chunk",
              self.chunkIndex + "/" + self.totalChunks,
              "to",
              self.chunkInputId,
              "isLast:",
              isLast,
            );
          }

          Shiny.setInputValue(
            self.chunkInputId,
            {
              name: self.currentFile.name,
              size: self.currentFile.size,
              chunkIndex: self.chunkIndex,
              totalChunks: self.totalChunks,
              isLast: isLast,
              data: base64Data,
              attempt: self.retryCount,
            },
            { priority: "event" },
          );
        };

        reader.onerror = () => this.handleNetworkRetry();
        reader.readAsDataURL(slice);
      },

      handleNetworkRetry: function () {
        if (this.isCancelled || !this.currentFile) return;

        if (this.retryCount < MAX_RETRIES) {
          this.retryCount++;
          if (this.progressBar) {
            this.progressBar.setAttribute("type", "indeterminate");
            this.progressBar.setAttribute(
              "text",
              "Reconnexion (" + this.retryCount + "/" + MAX_RETRIES + ")...",
            );
          }
          setTimeout(() => this.sendCurrentChunk(), RETRY_DELAY);
        } else {
          this.resetToIdle(
            "exclamation-mark-triangle",
            "Échec du transfert",
            "Cliquez ou glissez un fichier pour réessayer",
          );
          this.showMessage(
            "invalid",
            "exclamation-mark-triangle",
            "Erreur réseau : impossible de joindre le serveur après 3 tentatives.",
          );
        }
      },

      cancel: function () {
        if (!this.currentFile) return;

        this.resetToIdle(
          "upload-to",
          "Transfert annulé",
          "Cliquez ou glissez un fichier pour recommencer",
        );
        this.showMessage(
          "invalid",
          "x-circle",
          "Transfert interrompu : le fichier partiel a été supprimé du serveur.",
        );

        Shiny.setInputValue(
          this.cancelInputId,
          Math.random(),
          { priority: "event" },
        );
      },

      handleAck: function (msg) {
        if (window.console && window.console.debug) {
          console.debug(
            "[calcite-dropzone] ack received for",
            this.el.id,
            msg,
            "currentFile:",
            this.currentFile ? this.currentFile.name : null,
            "cancelled:",
            this.isCancelled,
          );
        }
        if (this.isCancelled || !this.currentFile) return;
        clearTimeout(this.watchdogTimer);

        if (msg.status === "retry") {
          this.handleNetworkRetry();
          return;
        }

        this.retryCount = 0;
        if (this.progressBar) {
          this.progressBar.setAttribute("type", "determinate");
        }

        this.chunkIndex++;
        this.offset += CHUNK_SIZE;

        const percent = Math.min(
          100,
          Math.round((this.chunkIndex / this.totalChunks) * 100),
        );
        if (this.progressBar) {
          // calcite-progress displays `value` on a 0..100 scale (100 = 100%).
          this.progressBar.value = percent;
          this.progressBar.setAttribute("value", String(percent));
          this.progressBar.setAttribute(
            "text",
            percent +
              " % (" +
              this.chunkIndex +
              "/" +
              this.totalChunks +
              " blocs)",
          );
        }

        if (this.chunkIndex < this.totalChunks) {
          this.sendCurrentChunk();
        } else {
          const finishedName = this.currentFile.name;
          this.currentFile = null;
          this.isCancelled = true;
          if (this.fileInput) this.fileInput.value = "";
          this.el.classList.remove("dz-uploading");
          if (this.iconEl) this.iconEl.setAttribute("icon", "check-circle");
          if (this.cancelBtn) this.cancelBtn.style.display = "none";
          if (this.titleEl) {
            this.titleEl.textContent = "Importation terminée : " + finishedName;
          }
          if (this.subtitleEl) {
            this.subtitleEl.textContent =
              "Glissez un nouveau fichier pour remplacer";
          }
          if (this.progressBar) {
            this.progressBar.value = 100;
            this.progressBar.setAttribute("value", "100");
            this.progressBar.setAttribute("text", "100 % - Transfert complet");
          }

          this.showMessage(
            "valid",
            "check-circle",
            "Fichier importé : " + finishedName,
          );

          Shiny.setInputValue(
            this.chunkInputId.replace(/_chunk$/, "_done"),
            { name: finishedName, totalChunks: this.totalChunks },
            { priority: "event" },
          );
        }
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

    el._dropzoneInstance = instance;
    return instance;
  };

  // Register the server acknowledgement handler for a dropzone element.
  // The server sends a custom message named "<element id>-ack" so that
  // several dropzones on the same page do not interfere with each other.
  const registerAckHandler = function (instance) {
    if (instance._ackRegistered) return;
    instance._ackRegistered = true;

    Shiny.addCustomMessageHandler(instance.ackEventName, function (msg) {
      instance.handleAck(msg || {});
    });
  };

  // Initialise every dropzone present in the DOM. Name is kept for parity
  // with the standalone prototype and to allow manual re-initialisation.
  const initDropzone = function (el) {
    if (!el || !el.id) return;
    const instance = ensureInstance(el);
    registerAckHandler(instance);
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
