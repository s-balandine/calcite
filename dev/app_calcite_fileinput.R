library(shiny)
library(data.table)

# Autoriser les fichiers volumineux via le transfert HTTP natif (ex: jusqu'à 2 Go)
options(shiny.maxRequestSize = 2000 * 1024^2)

# ==============================================================================
# 1. COMPOSANT UI : Encapsulation du fileInput() natif dans une interface Calcite
# ==============================================================================
calciteFileInputUI <- function(id, 
                               label = "Glissez votre fichier ici ou cliquez pour parcourir",
                               accept = NULL,
                               multiple = FALSE) {
  ns <- NS(id)
  
  tagList(
    tags$head(
      # Chargement de Calcite Design System via CDN officiel Esri
      tags$script(type = "module", src = "https://js.arcgis.com/calcite-components/3.0.3/calcite.esm.js"),
      tags$link(rel = "stylesheet", type = "text/css", href = "https://js.arcgis.com/calcite-components/3.0.3/calcite.css"),
      
      tags$style(HTML("
        /* Zone de dépôt Calcite */
        .calcite-dz-wrapper {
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
          position: relative;
        }
        .calcite-dz-wrapper:hover {
          border-color: var(--calcite-color-brand, #007ac2);
          background-color: var(--calcite-color-foreground-2, #f8f8f8);
        }
        .calcite-dz-wrapper.dz-dragover {
          border-color: var(--calcite-color-brand, #007ac2);
          background-color: var(--calcite-color-info-press, #e2f1fb);
        }
        .calcite-dz-wrapper.dz-uploading {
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
        /* Masquage visuel du fileInput natif tout en le gardant actif dans le DOM */
        .shiny-native-file-hidden {
          position: absolute !important;
          width: 1px !important;
          height: 1px !important;
          padding: 0 !important;
          margin: -1px !important;
          overflow: hidden !important;
          clip: rect(0, 0, 0, 0) !important;
          white-space: nowrap !important;
          border: 0 !important;
        }
      ")),
      
      tags$script(HTML("
        function initCalciteNativeWrapper(calciteZoneId, nativeContainerId) {
          const dropzone = document.getElementById(calciteZoneId);
          const nativeContainer = document.getElementById(nativeContainerId);
          if (!dropzone || !nativeContainer) return;

          const nativeInput = nativeContainer.querySelector('input[type="file"]');
          const nativeProgressBar = nativeContainer.querySelector('.progress-bar');
          
          const iconEl = dropzone.querySelector('calcite-icon');
          const titleEl = dropzone.querySelector('.calcite-dz-title');
          const subtitleEl = dropzone.querySelector('.calcite-dz-subtitle');
          const progressArea = dropzone.querySelector('.calcite-dz-progress-area');
          const calciteProgress = dropzone.querySelector('calcite-progress');

          // 1. Délégation du clic vers le véritable input file Shiny
          dropzone.addEventListener('click', () => {
            nativeInput.click();
          });

          // 2. Effets visuels Drag & Drop
          dropzone.addEventListener('dragover', (e) => {
            e.preventDefault();
            dropzone.classList.add('dz-dragover');
          });
          dropzone.addEventListener('dragleave', () => {
            dropzone.classList.remove('dz-dragover');
          });

          // 3. Injection des fichiers déposés dans le fileInput natif de Shiny
          dropzone.addEventListener('drop', (e) => {
            e.preventDefault();
            dropzone.classList.remove('dz-dragover');
            
            if (e.dataTransfer.files && e.dataTransfer.files.length > 0) {
              nativeInput.files = e.dataTransfer.files;
              nativeInput.dispatchEvent(new Event('change', { bubbles: true }));
            }
          });

          // 4. Démarrage visuel lors de la sélection d'un fichier
          nativeInput.addEventListener('change', () => {
            if (nativeInput.files && nativeInput.files.length > 0) {
              const files = nativeInput.files;
              const totalSize = Array.from(files).reduce((acc, f) => acc + f.size, 0);
              const labelName = files.length === 1 ? files[0].name : files.length + ' fichiers sélectionnés';

              dropzone.classList.add('dz-uploading');
              iconEl.setAttribute('icon', 'file-csv');
              titleEl.textContent = labelName;
              subtitleEl.textContent = 'Taille : ' + (totalSize / (1024 * 1024)).toFixed(2) + ' Mo — Transfert HTTP en cours...';
              
              progressArea.style.display = 'block';
              calciteProgress.setAttribute('value', '0');
              calciteProgress.setAttribute('text', '0 %');
            }
          });

          // 5. Synchronisation en temps réel avec la barre de progression native de Shiny
          const observer = new MutationObserver(() => {
            const widthStyle = nativeProgressBar.style.width;
            const textContent = nativeProgressBar.textContent.trim();
            
            if (widthStyle && widthStyle.endsWith('%')) {
              const pct = parseFloat(widthStyle) || 0;
              calciteProgress.setAttribute('value', pct / 100);
              calciteProgress.setAttribute('text', Math.round(pct) + ' %');
            }

            if (textContent === 'Upload complete') {
              dropzone.classList.remove('dz-uploading');
              iconEl.setAttribute('icon', 'check-circle');
              calciteProgress.setAttribute('value', '1');
              calciteProgress.setAttribute('text', '100 % - Transfert terminé');
              subtitleEl.textContent = 'Fichier prêt. Glissez un autre fichier pour remplacer.';
            }
          });

          observer.observe(nativeProgressBar, {
            attributes: true,
            attributeFilter: ['style'],
            childList: true,
            characterData: true,
            subtree: true
          });
        }
      "))
    ),
    
    # Façade visuelle Calcite
    tags$`calcite-card`(
      tags$div(
        id = ns("calcite_zone"),
        class = "calcite-dz-wrapper",
        
        tags$`calcite-icon`(icon = "upload-to", scale = "l"),
        tags$p(class = "calcite-dz-title", label),
        tags$p(class = "calcite-dz-subtitle", "Transfert HTTP natif Shiny (haute vitesse et nettoyage automatique)"),
        
        tags$div(
          class = "calcite-dz-progress-area",
          tags$`calcite-progress`(type = "determinate", value = "0", text = "0 %")
        )
      ),
      
      # Moteur fileInput() natif de Shiny encapsulé et masqué visuellement
      tags$div(
        id = ns("native_container"),
        class = "shiny-native-file-hidden",
        fileInput(
          inputId = ns("file"),
          label = NULL,
          multiple = multiple,
          accept = accept
        )
      )
    ),
    
    tags$script(HTML(sprintf(
      "$(document).on('shiny:connected', function() { initCalciteNativeWrapper('%s', '%s'); });",
      ns("calcite_zone"), ns("native_container")
    )))
  )
}

# ==============================================================================
# 2. MODULE SERVEUR : Retourne exactement le dataframe standard de fileInput()
# ==============================================================================
calciteFileInputServer <- function(id) {
  moduleServer(id, function(input, output, session) {
    reactive({
      input$file
    })
  })
}

# ==============================================================================
# 3. APPLICATION SHINY DE DÉMONSTRATION
# ==============================================================================
ui <- tagList(
  tags$`calcite-shell`(
    tags$`calcite-navigation`(
      slot = "header",
      tags$`calcite-navigation-logo`(
        slot = "logo",
        heading = "Importateur Calcite + Shiny Natif",
        description = "Encapsulation de fileInput() avec Drag & Drop"
      )
    ),
    
    tags$div(
      style = "max-width: 650px; margin: 40px auto; padding: 0 20px;",
      calciteFileInputUI(
        id = "mon_fichier",
        label = "Glissez un fichier CSV ici ou cliquez pour parcourir",
        accept = c(".csv", ".txt", ".tsv")
      ),
      tags$br(),
      uiOutput("resultat_ui")
    )
  )
)

server <- function(input, output, session) {
  fichier <- calciteFileInputServer("mon_fichier")
  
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
        tags$div(slot = "title", paste("Fichier chargé :", fichier()$name)),
        tags$div(
          slot = "message",
          sprintf(
            "%s lignes et %s colonnes chargées en mémoire (%.2f Mo).",
            format(nrow(donnees()), big.mark = " "),
            ncol(donnees()),
            fichier()$size / (1024^2)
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
