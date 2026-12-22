// Custom Shiny input binding for calcite-color-picker
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "alphaChannel",
      "channelsDisabled",
      "clearable",
      "disabled",
      "fieldDisabled",
      "format",
      "hexDisabled",
      "messageOverrides",
      "numberingSystem",
      "savedDisabled",
      "scale",
      "storageId",
      "value"
    ];
  const events = [
      "calciteColorPickerChange",
      "calciteColorPickerInput"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-color-picker");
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
      $(el).trigger("calciteColorPickerInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteColorPickerInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteColorPickerInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteColorPickerInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteColorPicker");
})();

