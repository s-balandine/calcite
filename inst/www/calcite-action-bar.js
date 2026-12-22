// Custom Shiny input binding for calcite-action-bar
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "actionsEndGroupLabel",
      "actionsStartGroupLabel",
      "expandDisabled",
      "expanded",
      "expandPosition",
      "expandToggleDisabled",
      "floating",
      "layout",
      "messageOverrides",
      "overflowActionsDisabled",
      "overflowMode",
      "overlayPositioning",
      "position",
      "scale",
      "selectionAppearance"
    ];
  const events = [
      "calciteActionBarCollapse",
      "calciteActionBarExpand",
      "calciteActionBarToggle"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-action-bar");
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
      $(el).trigger("calciteActionBarInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteActionBarInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteActionBarInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteActionBarInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteActionBar");
})();

