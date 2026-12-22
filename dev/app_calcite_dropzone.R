library(shiny)
library(data.table)
library(base64enc)

options(shiny.maxRequestSize = 10 * 1024^2)

# ==============================================================================
# 1. COMPOSANT UI : Zone de dépôt Calcite avec découpage par morceaux (Chunks)
# ==============================================================================
calciteDropzoneUI <- function(id, label = "Glissez un fichier volumineux ici ou cliquez pour parcourir") {
  ns <- NS(id)

  tagList(
    tags$head(
      # Chargement de Calcite Components via CDN officiel Esri
      tags$script(type = "module", src = "https://js.arcgis.com/calcite-components/3.0.3/calcite.esm.js"),
      tags$link(rel = "stylesheet", type = "text/css", href = "https://js.arcgis.com/calcite-components/3.0.3/calcite.css"),

      tags$style(HTML("
        .calcite-dz-zone {
          border: 2px dashed var(--calcite-color-border-1, #cacaca);
          border-radius: var(--calcite-corner-radius, 4px);
          background-color: var(--calcite-color-foreground-1, #ffffff);
          padding: 32px 24px;
          text-align: center;
          cursor: pointer;
          transition: all 0.2s ease-in-out;
          display: flex;
          flex-direction: column;
          align-items: center;
          gap: 12px;
        }
        .calcite-dz-zone:hover {
          border-color: var(--calcite-color-brand, #007ac2);
          background-color: var(--calcite-color-foreground-2, #f8f8f8);
        }
        .calcite-dz-zone.dz-dragover {
          border-color: var(--calcite-color-brand, #007ac2);
          background-color: var(--calcite-color-info-press, #e2f1fb);
        }
        .calcite-dz-zone.dz-uploading {
          cursor: default;
          border-style: solid;
          border-color: var(--calcite-color-brand, #007ac2);
        }
        .calcite-dz-title {
          font-size: var(--calcite-font-size-0, 16px);
          font-weight: var(--calcite-font-weight-medium, 500);
          color: var(--calcite-color-text-1, #151515);
          margin: 0;
        }
        .calcite-dz-subtitle {
          font-size: var(--calcite-font-size--1, 14px);
          color: var(--calcite-color-text-3, #6a6a6a);
          margin: 0;
        }
        .calcite-dz-progress-area {
          width: 100%;
          margin-top: 8px;
          display: none;
        }
      ")),

      tags$script(HTML(r"(
        function initCalciteDropzone(containerId, chunkInputId, cancelInputId, ackEventName) {
          const dropzone = document.getElementById(containerId);
          const fileInput = dropzone.querySelector('input[type="file"]');
          const iconEl = dropzone.querySelector('calcite-icon');
          const titleEl = dropzone.querySelector('.calcite-dz-title');
          const subtitleEl = dropzone.querySelector('.calcite-dz-subtitle');
          const progressArea = dropzone.querySelector('.calcite-dz-progress-area');
          const progressBar = dropzone.querySelector('calcite-progress');
          const cancelBtn = dropzone.querySelector('calcite-button');
          const noticeEl = document.getElementById(containerId + '-notice');

          const CHUNK_SIZE = 1024 * 1024; // 1 Mo par morceau
          const MAX_RETRIES = 3;

          let currentFile = null;
          let offset = 0;
          let chunkIndex = 0;
          let totalChunks = 0;
          let isCancelled = false;
          let retryCount = 0;
          let watchdogTimer = null;

          dropzone.addEventListener('click', (e) => {
            if (e.target.closest('calcite-button') || currentFile !== null) return;
            fileInput.click();
          });

          dropzone.addEventListener('dragover', (e) => {
            e.preventDefault();
            if (!currentFile) dropzone.classList.add('dz-dragover');
          });
          dropzone.addEventListener('dragleave', () => {
            dropzone.classList.remove('dz-dragover');
          });
          dropzone.addEventListener('drop', (e) => {
            e.preventDefault();
            dropzone.classList.remove('dz-dragover');
            if (!currentFile && e.dataTransfer.files.length) {
              startUpload(e.dataTransfer.files[0]);
            }
          });
          fileInput.addEventListener('change', (e) => {
            if (!currentFile && e.target.files.length) {
              startUpload(e.target.files[0]);
            }
          });

          cancelBtn.addEventListener('click', (e) => {
            e.stopPropagation();
            if (!currentFile) return;

            isCancelled = true;
            clearTimeout(watchdogTimer);
            currentFile = null;
            fileInput.value = '';

            dropzone.classList.remove('dz-uploading');
            iconEl.setAttribute('icon', 'upload-to');
            cancelBtn.style.display = 'none';
            progressArea.style.display = 'none';

            titleEl.textContent = 'Transfert annulé';
            subtitleEl.textContent = 'Cliquez ou glissez un fichier pour recommencer';
            showNotice('warning', 'Transfert interrompu', 'Le fichier partiel a été supprimé du serveur.');

            Shiny.setInputValue(cancelInputId, Math.random(), {priority: 'event'});
          });

          function showNotice(kind, title, message) {
            noticeEl.setAttribute('kind', kind);
            noticeEl.querySelector('[slot="title"]').textContent = title;
            noticeEl.querySelector('[slot="message"]').textContent = message;
            noticeEl.setAttribute('open', '');
          }

          function startUpload(file) {
            currentFile = file;
            offset = 0;
            chunkIndex = 0;
            totalChunks = Math.ceil(file.size / CHUNK_SIZE);
            isCancelled = false;
            retryCount = 0;

            noticeEl.removeAttribute('open');
            dropzone.classList.add('dz-uploading');
            iconEl.setAttribute('icon', 'file-csv');
            progressArea.style.display = 'block';
            cancelBtn.style.display = 'inline-block';

            progressBar.setAttribute('type', 'determinate');
            progressBar.setAttribute('value', '0');
            progressBar.setAttribute('text', '0 %');

            titleEl.textContent = file.name;
            subtitleEl.textContent = 'Taille : ' + (file.size / (1024 * 1024)).toFixed(2) + ' Mo';

            sendCurrentChunk();
          }

          function sendCurrentChunk() {
            if (!currentFile || isCancelled || offset >= currentFile.size) return;

            const slice = currentFile.slice(offset, offset + CHUNK_SIZE);
            const reader = new FileReader();

            reader.onload = function(e) {
              if (isCancelled) return;
              const base64Data = e.target.result.split(',')[1];
              const isLast = (chunkIndex + 1) >= totalChunks;

              clearTimeout(watchdogTimer);
              watchdogTimer = setTimeout(() => handleNetworkRetry(), 10000);

              Shiny.setInputValue(chunkInputId, {
                name: currentFile.name,
                size: currentFile.size,
                chunkIndex: chunkIndex,
                totalChunks: totalChunks,
                isLast: isLast,
                data: base64Data,
                attempt: retryCount
              }, {priority: 'event'});
            };

            reader.onerror = () => handleNetworkRetry();
            reader.readAsDataURL(slice);
          }

          function handleNetworkRetry() {
            if (isCancelled || !currentFile) return;

            if (retryCount < MAX_RETRIES) {
              retryCount++;
              progressBar.setAttribute('type', 'indeterminate');
              progressBar.setAttribute('text', 'Reconnexion (' + retryCount + '/' + MAX_RETRIES + ')...');
              setTimeout(sendCurrentChunk, 1500);
            } else {
              clearTimeout(watchdogTimer);
              currentFile = null;
              fileInput.value = '';
              dropzone.classList.remove('dz-uploading');
              iconEl.setAttribute('icon', 'exclamation-mark-triangle');
              cancelBtn.style.display = 'none';
              progressArea.style.display = 'none';

              titleEl.textContent = 'Échec du transfert';
              subtitleEl.textContent = 'Cliquez ou glissez un fichier pour réessayer';
              showNotice('danger', 'Erreur réseau', 'Impossible de joindre le serveur après 3 tentatives.');
            }
          }

          Shiny.addCustomMessageHandler(ackEventName, function(msg) {
            if (isCancelled || !currentFile) return;
            clearTimeout(watchdogTimer);

            if (msg.status === 'retry') {
              handleNetworkRetry();
              return;
            }

            retryCount = 0;
            progressBar.setAttribute('type', 'determinate');

            chunkIndex++;
            offset += CHUNK_SIZE;

            const percent = Math.min(100, Math.round((chunkIndex / totalChunks) * 100));
            progressBar.setAttribute('value', percent / 100);
            progressBar.setAttribute('text', percent + ' % (' + chunkIndex + '/' + totalChunks + ' blocs)');

            if (chunkIndex < totalChunks) {
              sendCurrentChunk();
            } else {
              const finishedName = currentFile.name;
              currentFile = null;
              fileInput.value = '';
              dropzone.classList.remove('dz-uploading');
              iconEl.setAttribute('icon', 'check-circle');
              cancelBtn.style.display = 'none';

              titleEl.textContent = 'Importation terminée : ' + finishedName;
              subtitleEl.textContent = 'Glissez un nouveau fichier pour remplacer';
              progressBar.setAttribute('text', '100 % - Transfert complet');
            }
          });
        }
      )"))
    ),

    tags$div(
      style = "display: flex; flex-direction: column; gap: 12px;",

      tags$`calcite-card`(
        tags$div(
          id = ns("zone"),
          class = "calcite-dz-zone",
          tags$input(type = "file", style = "display: none;"),

          tags$`calcite-icon`(icon = "upload-to", scale = "l"),
          tags$p(class = "calcite-dz-title", label),
          tags$p(class = "calcite-dz-subtitle", "Fichiers volumineux (> 50 Mo) découpés automatiquement"),

          tags$div(
            class = "calcite-dz-progress-area",
            tags$`calcite-progress`(type = "determinate", value = "0", text = "0 %")
          ),

          tags$`calcite-button`(
            kind = "danger",
            appearance = "outline",
            scale = "s",
            `icon-start` = "x-circle",
            style = "display: none; margin-top: 8px;",
            "Annuler le transfert"
          )
        )
      ),

      tags$`calcite-notice`(
        id = paste0(ns("zone"), "-notice"),
        icon = "information",
        closable = TRUE,
        tags$div(slot = "title"),
        tags$div(slot = "message")
      )
    ),

    tags$script(HTML(sprintf(
      "$(document).on('shiny:connected', function() { initCalciteDropzone('%s', '%s', '%s', '%s'); });",
      ns("zone"), ns("chunk_data"), ns("cancel_upload"), ns("chunk_ack")
    )))
  )
}

# ==============================================================================
# 2. MODULE SERVEUR : Réception, assemblage sur disque et gestion des erreurs
# ==============================================================================
calciteDropzoneServer <- function(id) {
  moduleServer(id, function(input, output, session) {
    completed_file <- reactiveVal(NULL)
    current_temp_path <- reactiveVal(NULL)
    expected_chunk <- reactiveVal(0)

    # Suppression du fichier partiel si l'utilisateur annule
    observeEvent(input$cancel_upload, {
      path <- current_temp_path()
      if (!is.null(path) && file.exists(path)) {
        unlink(path)
      }
      current_temp_path(NULL)
      expected_chunk(0)
    })

    # Réception et écriture séquentielle des morceaux
    observeEvent(input$chunk_data, {
      chunk <- input$chunk_data

      if (chunk$chunkIndex == 0) {
        old_path <- current_temp_path()
        if (!is.null(old_path) && file.exists(old_path)) {
          unlink(old_path)
        }

        ext <- tools::file_ext(chunk$name)
        temp_file <- tempfile(fileext = ifelse(ext == "", "", paste0(".", ext)))
        current_temp_path(temp_file)
        expected_chunk(0)
      }

      if (chunk$chunkIndex != expected_chunk()) {
        session$sendCustomMessage(session$ns("chunk_ack"), list(status = "retry"))
        return()
      }

      write_success <- tryCatch({
        raw_bytes <- base64enc::base64decode(chunk$data)
        con <- file(current_temp_path(), open = "ab")
        on.exit(close(con), add = TRUE)
        writeBin(raw_bytes, con)
        TRUE
      }, error = function(e) {
        FALSE
      })

      if (!write_success) {
        session$sendCustomMessage(session$ns("chunk_ack"), list(status = "retry"))
        return()
      }

      expected_chunk(expected_chunk() + 1)

      if (isTRUE(chunk$isLast)) {
        completed_file(list(
          name = chunk$name,
          size = chunk$size,
          datapath = current_temp_path()
        ))
        current_temp_path(NULL)
      }

      session$sendCustomMessage(session$ns("chunk_ack"), list(status = "ok"))
    })

    return(completed_file)
  })
}

# ==============================================================================
# 3. APPLICATION SHINY : Shell Calcite + Lecture rapide via data.table::fread
# ==============================================================================
ui <- tagList(
  tags$`calcite-shell`(
    tags$`calcite-navigation`(
      slot = "header",
      tags$`calcite-navigation-logo`(
        slot = "logo",
        heading = "Importateur de Données",
        description = "Interface Calcite Design System"
      )
    ),

    tags$div(
      style = "max-width: 650px; margin: 40px auto; padding: 0 20px;",
      calciteDropzoneUI("gros_csv"),
      tags$br(),
      uiOutput("resultat_ui")
    )
  )
)

server <- function(input, output, session) {
  fichier <- calciteDropzoneServer("gros_csv")

  donnees <- reactive({
    req(fichier())

    withProgress(message = "Lecture des données via data.table...", value = 0.2, {
      dt <- tryCatch({
        data.table::fread(fichier()$datapath, showProgress = FALSE)
      }, error = function(e) {
        showNotification(paste("Erreur de lecture :", e$message), type = "error")
        return(NULL)
      })
      setProgress(1)
      dt
    })
  })

  output$resultat_ui <- renderUI({
    req(donnees())
    tagList(
      tags$`calcite-notice`(
        kind = "success",
        icon = "check-circle",
        open = TRUE,
        tags$div(slot = "title", "Données prêtes"),
        tags$div(
          slot = "message",
          sprintf(
            "%s lignes et %s colonnes chargées en mémoire.",
            format(nrow(donnees()), big.mark = " "),
            ncol(donnees())
          )
        )
      ),
      tags$br(),
      tags$`calcite-card`(
        tags$div(
          style = "overflow-x: auto;",
          tableOutput("apercu_table")
        )
      )
    )
  })

  output$apercu_table <- renderTable({
    req(donnees())
    head(donnees(), 10)
  })
}

shinyApp(ui, server)
