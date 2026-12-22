// Custom Shiny input binding for calcite-combobox
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "allowCustomValues",
      "clearDisabled",
      "disabled",
      "filteredItems",
      "filterProps",
      "filterText",
      "flipPlacements",
      "form",
      "label",
      "labelText",
      "maxItems",
      "messageOverrides",
      "name",
      "open",
      "overlayPositioning",
      "placeholder",
      "placeholderIcon",
      "placeholderIconFlipRtl",
      "placement",
      "readOnly",
      "required",
      "scale",
      "selectAllEnabled",
      "selectedItems",
      "selectionAppearance",
      "selectionDisplay",
      "selectionMode",
      "status",
      "topLayerDisabled",
      "validationIcon",
      "validationMessage",
      "validity",
      "value"
    ];
  const events = [
      "calciteComboboxBeforeClose",
      "calciteComboboxBeforeOpen",
      "calciteComboboxChange",
      "calciteComboboxChipClose",
      "calciteComboboxClose",
      "calciteComboboxFilterChange",
      "calciteComboboxOpen"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-combobox");
    },

    getId: function (el) {
      return el.id;
    },

    getValue: function (el) {
      const values = {};
      properties.forEach((prop) => {
        values[prop] = el[prop] ?? el.getAttribute(prop);
      });
      return values;
    },

    setValue: function (el, data) {
      Object.entries(data).forEach(([key, value]) => {
        if (properties.includes(key)) {
          el[key] = value;
        }
      });
      $(el).trigger("calciteComboboxInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteComboboxInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteComboboxInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteComboboxInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteCombobox");
})();

