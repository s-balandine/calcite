// Custom Shiny input binding for calcite-split-button
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "appearance",
      "disabled",
      "download",
      "dropdownIconType",
      "dropdownLabel",
      "flipPlacements",
      "href",
      "kind",
      "loading",
      "overlayPositioning",
      "placement",
      "primaryIconEnd",
      "primaryIconFlipRtl",
      "primaryIconStart",
      "primaryLabel",
      "primaryText",
      "rel",
      "scale",
      "target",
      "topLayerDisabled",
      "width"
    ];
  const events = [
      "calciteSplitButtonPrimaryClick",
      "calciteSplitButtonSecondaryClick"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-split-button");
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
      $(el).trigger("calciteSplitButtonInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteSplitButtonInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteSplitButtonInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteSplitButtonInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteSplitButton");
})();

