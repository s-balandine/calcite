// Custom Shiny input binding for calcite-input-date-picker
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "calendars",
      "clearable",
      "disabled",
      "flipPlacements",
      "focusTrapDisabled",
      "form",
      "headingLevel",
      "label",
      "labelText",
      "layout",
      "max",
      "maxAsDate",
      "messageOverrides",
      "min",
      "minAsDate",
      "monthStyle",
      "name",
      "numberingSystem",
      "open",
      "overlayPositioning",
      "placeholder",
      "placement",
      "proximitySelectionDisabled",
      "range",
      "readOnly",
      "required",
      "scale",
      "status",
      "topLayerDisabled",
      "validationIcon",
      "validationMessage",
      "validity",
      "value",
      "valueAsDate"
    ];
  const events = [
      "calciteInputDatePickerBeforeClose",
      "calciteInputDatePickerBeforeOpen",
      "calciteInputDatePickerChange",
      "calciteInputDatePickerClose",
      "calciteInputDatePickerOpen"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-input-date-picker");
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
      $(el).trigger("calciteInputDatePickerInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteInputDatePickerInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteInputDatePickerInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteInputDatePickerInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteInputDatePicker");
})();

