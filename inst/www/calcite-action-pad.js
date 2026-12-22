// Custom Shiny input binding for calcite-action-pad
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "actionsEndGroupLabel",
      "expandDisabled",
      "expanded",
      "layout",
      "messageOverrides",
      "overlayPositioning",
      "position",
      "scale",
      "selectionAppearance"
    ];
  const events = [
      "calciteActionPadCollapse",
      "calciteActionPadExpand",
      "calciteActionPadToggle"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-action-pad");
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
      $(el).trigger("calciteActionPadInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteActionPadInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteActionPadInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteActionPadInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteActionPad");
})();

