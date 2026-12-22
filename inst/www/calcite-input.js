// Custom Shiny input binding for calcite-input
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "accept",
      "alignment",
      "autocomplete",
      "clearable",
      "disabled",
      "files",
      "form",
      "groupSeparator",
      "icon",
      "iconFlipRtl",
      "inlineEdit",
      "inlineEditing",
      "inlineEditingBeforeConfirm",
      "label",
      "labelText",
      "loading",
      "max",
      "maxLength",
      "messageOverrides",
      "min",
      "minLength",
      "multiple",
      "name",
      "numberButtonType",
      "numberingSystem",
      "pattern",
      "placeholder",
      "prefixText",
      "readOnly",
      "required",
      "scale",
      "status",
      "step",
      "suffixText",
      "type",
      "validationIcon",
      "validationMessage",
      "validity",
      "value"
    ];
  const events = [
      "calciteInputChange",
      "calciteInputInlineEditingCancel",
      "calciteInputInlineEditingChange",
      "calciteInputInlineEditingConfirm",
      "calciteInputInput"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-input");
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
      $(el).trigger("calciteInputInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteInputInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteInputInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteInputInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteInput");
})();

