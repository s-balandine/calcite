// Custom Shiny input binding for calcite-input-time-zone
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "clearable",
      "disabled",
      "form",
      "label",
      "labelText",
      "maxItems",
      "messageOverrides",
      "mode",
      "name",
      "offsetStyle",
      "open",
      "overlayPositioning",
      "placeholder",
      "readOnly",
      "referenceDate",
      "scale",
      "status",
      "topLayerDisabled",
      "validationIcon",
      "validationMessage",
      "validity",
      "value"
    ];
  const events = [
      "calciteInputTimeZoneBeforeClose",
      "calciteInputTimeZoneBeforeOpen",
      "calciteInputTimeZoneChange",
      "calciteInputTimeZoneClose",
      "calciteInputTimeZoneOpen"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-input-time-zone");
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
      $(el).trigger("calciteInputTimeZoneInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteInputTimeZoneInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteInputTimeZoneInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteInputTimeZoneInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteInputTimeZone");
})();

