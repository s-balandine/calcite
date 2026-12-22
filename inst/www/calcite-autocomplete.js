// Custom Shiny input binding for calcite-autocomplete
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "alignment",
      "autocomplete",
      "disabled",
      "flipPlacements",
      "form",
      "icon",
      "iconFlipRtl",
      "inputValue",
      "label",
      "labelText",
      "loading",
      "maxLength",
      "messageOverrides",
      "minLength",
      "name",
      "open",
      "overlayPositioning",
      "pattern",
      "placeholder",
      "placement",
      "prefixText",
      "readOnly",
      "required",
      "scale",
      "status",
      "suffixText",
      "topLayerDisabled",
      "validationIcon",
      "validationMessage",
      "validity",
      "value"
    ];
  const events = [
      "calciteAutocompleteBeforeClose",
      "calciteAutocompleteBeforeOpen",
      "calciteAutocompleteChange",
      "calciteAutocompleteClose",
      "calciteAutocompleteOpen",
      "calciteAutocompleteTextChange",
      "calciteAutocompleteTextInput"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-autocomplete");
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
      $(el).trigger("calciteAutocompleteInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteAutocompleteInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteAutocompleteInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteAutocompleteInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteAutocomplete");
})();

