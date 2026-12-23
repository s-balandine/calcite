# dropzone UI - rest state, no accept

    Code
      cat(as.character(calcite_dropzone("upload")))
    Output
      <div id="upload" class="calcite-dz-zone">
        <input type="file" style="display: none;"/>
        <calcite-icon icon="upload-to" scale="l" class="calcite-dz-icon"></calcite-icon>
        <p class="calcite-dz-title">Glissez un fichier ici ou cliquez pour parcourir</p>
        <p class="calcite-dz-subtitle">Fichiers volumineux pris en charge</p>
        <div class="calcite-dz-progress-area">
          <calcite-progress type="determinate" value="0" text="0 %"></calcite-progress>
        </div>
        <calcite-button kind="danger" appearance="outline" scale="s" icon-start="x-circle" data-role="cancel" style="display: none; margin-top: 8px;">Annuler le transfert</calcite-button>
      </div>

# dropzone UI - rest state with accepted types (icons row)

    Code
      cat(as.character(el))
    Output
      <div id="upload" class="calcite-dz-zone">
        <input type="file" style="display: none;" accept=".csv,.geojson,.json,.xlsx,.png"/>
        <calcite-icon icon="upload-to" scale="l" class="calcite-dz-icon"></calcite-icon>
        <p class="calcite-dz-title">Glissez un fichier ici ou cliquez pour parcourir</p>
        <p class="calcite-dz-subtitle">Fichiers volumineux pris en charge</p>
        <div class="calcite-dz-accepted">
          <calcite-icon icon="file-csv" scale="m" class="calcite-dz-accepted-icon"></calcite-icon>
          <calcite-icon icon="file-code" scale="m" class="calcite-dz-accepted-icon"></calcite-icon>
          <calcite-icon icon="file-spreadsheet" scale="m" class="calcite-dz-accepted-icon"></calcite-icon>
          <calcite-icon icon="image" scale="m" class="calcite-dz-accepted-icon"></calcite-icon>
        </div>
        <div class="calcite-dz-progress-area">
          <calcite-progress type="determinate" value="0" text="0 %"></calcite-progress>
        </div>
        <calcite-button kind="danger" appearance="outline" scale="s" icon-start="x-circle" data-role="cancel" style="display: none; margin-top: 8px;">Annuler le transfert</calcite-button>
      </div>

# dropzone UI - custom labels and MIME accept

    Code
      cat(as.character(el))
    Output
      <div id="upload" class="calcite-dz-zone">
        <input type="file" style="display: none;" accept="text/csv,image/*"/>
        <calcite-icon icon="upload-to" scale="l" class="calcite-dz-icon"></calcite-icon>
        <p class="calcite-dz-title">Déposez vos données ici</p>
        <p class="calcite-dz-subtitle">CSV ou images uniquement</p>
        <div class="calcite-dz-accepted">
          <calcite-icon icon="file-csv" scale="m" class="calcite-dz-accepted-icon"></calcite-icon>
          <calcite-icon icon="image" scale="m" class="calcite-dz-accepted-icon"></calcite-icon>
        </div>
        <div class="calcite-dz-progress-area">
          <calcite-progress type="determinate" value="0" text="0 %"></calcite-progress>
        </div>
        <calcite-button kind="danger" appearance="outline" scale="s" icon-start="x-circle" data-role="cancel" style="display: none; margin-top: 8px;">Annuler le transfert</calcite-button>
      </div>

# dropzone CSS - upload states (valid/invalid/warning/uploading)

    Code
      cat(state_rules, sep = "\n")
    Output
      .calcite-dz-zone.dz-uploading {
      .calcite-dz-zone.dz-valid {
      .calcite-dz-zone.dz-valid .calcite-dz-icon {
      .calcite-dz-zone.dz-valid calcite-progress {
      .calcite-dz-zone.dz-invalid {
      .calcite-dz-zone.dz-invalid .calcite-dz-icon {
      .calcite-dz-zone.dz-invalid calcite-progress {
      .calcite-dz-zone.dz-warning {
      .calcite-dz-zone.dz-warning .calcite-dz-icon {
      .calcite-dz-zone.dz-warning calcite-progress {
      .calcite-dz-zone.dz-uploading .calcite-dz-accepted,
      .calcite-dz-zone.dz-valid .calcite-dz-accepted,
      .calcite-dz-zone.dz-invalid .calcite-dz-accepted,
      .calcite-dz-zone.dz-warning .calcite-dz-accepted {

