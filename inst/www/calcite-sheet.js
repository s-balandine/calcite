// Custom Shiny input binding for calcite-sheet
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "beforeClose",
      "displayMode",
      "escapeDisabled",
      "focusTrapDisabled",
      "focusTrapOptions",
      "height",
      "heightScale",
      "label",
      "messageOverrides",
      "modalDisabled",
      "open",
      "outsideCloseDisabled",
      "position",
      "resizable",
      "topLayerDisabled",
      "width",
      "widthScale"
    ];
  const events = [
      "calciteSheetBeforeClose",
      "calciteSheetBeforeOpen",
      "calciteSheetClose",
      "calciteSheetOpen"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-sheet");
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
      $(el).trigger("calciteSheetInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteSheetInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteSheetInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteSheetInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteSheet");
})();

