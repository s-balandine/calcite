// Custom Shiny input binding for calcite-popover
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "autoClose",
      "closable",
      "flipDisabled",
      "flipPlacements",
      "focusTrapDisabled",
      "focusTrapOptions",
      "heading",
      "headingLevel",
      "label",
      "messageOverrides",
      "offsetDistance",
      "offsetSkidding",
      "open",
      "overlayPositioning",
      "placement",
      "pointerDisabled",
      "referenceElement",
      "scale",
      "topLayerDisabled",
      "triggerDisabled"
    ];
  const events = [
      "calcitePopoverBeforeClose",
      "calcitePopoverBeforeOpen",
      "calcitePopoverClose",
      "calcitePopoverOpen"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-popover");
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
      $(el).trigger("calcitePopoverInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calcitePopoverInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calcitePopoverInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calcitePopoverInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calcitePopover");
})();

