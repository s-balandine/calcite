// Custom Shiny input binding for calcite-tooltip
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "closeOnClick",
      "label",
      "offsetDistance",
      "offsetSkidding",
      "open",
      "overlayPositioning",
      "placement",
      "pointerDisabled",
      "referenceElement",
      "scale",
      "topLayerDisabled"
    ];
  const events = [
      "calciteTooltipBeforeClose",
      "calciteTooltipBeforeOpen",
      "calciteTooltipClose",
      "calciteTooltipOpen"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-tooltip");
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
      $(el).trigger("calciteTooltipInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteTooltipInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteTooltipInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteTooltipInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteTooltip");
})();

