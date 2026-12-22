// Custom Shiny input binding for calcite-input-time-picker
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "clearable",
      "disabled",
      "focusTrapDisabled",
      "form",
      "hourFormat",
      "label",
      "labelText",
      "max",
      "messageOverrides",
      "min",
      "name",
      "numberingSystem",
      "open",
      "overlayPositioning",
      "placeholder",
      "placement",
      "readOnly",
      "required",
      "scale",
      "status",
      "step",
      "validationIcon",
      "validationMessage",
      "validity",
      "value"
    ];
  const events = [
      "calciteInputTimePickerBeforeClose",
      "calciteInputTimePickerBeforeOpen",
      "calciteInputTimePickerChange",
      "calciteInputTimePickerClose",
      "calciteInputTimePickerOpen"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-input-time-picker");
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
      $(el).trigger("calciteInputTimePickerInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteInputTimePickerInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteInputTimePickerInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteInputTimePickerInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteInputTimePicker");
})();

