// Custom Shiny input binding for calcite-dialog
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "beforeClose",
      "closeDisabled",
      "description",
      "dragEnabled",
      "escapeDisabled",
      "focusTrapDisabled",
      "focusTrapOptions",
      "fullscreenDisabled",
      "heading",
      "headingLevel",
      "icon",
      "iconFlipRtl",
      "kind",
      "loading",
      "menuOpen",
      "messageOverrides",
      "modal",
      "open",
      "outsideCloseDisabled",
      "overlayPositioning",
      "placement",
      "resizable",
      "scale",
      "topLayerDisabled",
      "width",
      "widthScale"
    ];
  const events = [
      "calciteDialogBeforeClose",
      "calciteDialogBeforeOpen",
      "calciteDialogClose",
      "calciteDialogOpen",
      "calciteDialogScroll"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-dialog");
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
      $(el).trigger("calciteDialogInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteDialogInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteDialogInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteDialogInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteDialog");
})();

