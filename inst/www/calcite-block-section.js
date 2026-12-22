// Custom Shiny input binding for calcite-block-section
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "expanded",
      "iconEnd",
      "iconFlipRtl",
      "iconStart",
      "messageOverrides",
      "open",
      "scale",
      "status",
      "text",
      "toggleDisplay"
    ];
  const events = [
      "calciteBlockSectionCollapse",
      "calciteBlockSectionExpand",
      "calciteBlockSectionToggle"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-block-section");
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
      $(el).trigger("calciteBlockSectionInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteBlockSectionInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteBlockSectionInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteBlockSectionInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteBlockSection");
})();

