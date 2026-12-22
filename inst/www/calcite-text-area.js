// Custom Shiny input binding for calcite-text-area
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "columns",
      "disabled",
      "form",
      "groupSeparator",
      "label",
      "labelText",
      "limitText",
      "loading",
      "maxLength",
      "messageOverrides",
      "minLength",
      "name",
      "numberingSystem",
      "placeholder",
      "readOnly",
      "required",
      "resize",
      "rows",
      "scale",
      "status",
      "validationIcon",
      "validationMessage",
      "validity",
      "value",
      "wrap"
    ];
  const events = [
      "calciteTextAreaChange",
      "calciteTextAreaInput"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-text-area");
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
      $(el).trigger("calciteTextAreaInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteTextAreaInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteTextAreaInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteTextAreaInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteTextArea");
})();

