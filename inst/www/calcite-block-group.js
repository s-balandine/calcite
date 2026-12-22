// Custom Shiny input binding for calcite-block-group
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "canPull",
      "canPut",
      "disabled",
      "dragEnabled",
      "expandMode",
      "group",
      "label",
      "loading",
      "scale",
      "sortDisabled"
    ];
  const events = [
      "calciteBlockGroupDragEnd",
      "calciteBlockGroupDragStart",
      "calciteBlockGroupMoveHalt",
      "calciteBlockGroupOrderChange"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-block-group");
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
      $(el).trigger("calciteBlockGroupInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteBlockGroupInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteBlockGroupInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteBlockGroupInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteBlockGroup");
})();

