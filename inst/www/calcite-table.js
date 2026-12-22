// Custom Shiny input binding for calcite-table
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "bordered",
      "caption",
      "currentPage",
      "groupSeparator",
      "interactionMode",
      "layout",
      "messageOverrides",
      "numbered",
      "numberingSystem",
      "pageSize",
      "scale",
      "selectedItems",
      "selectionDisplay",
      "selectionMode",
      "stickyHeader",
      "striped"
    ];
  const events = [
      "calciteTablePageChange",
      "calciteTableSelect"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-table");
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
      $(el).trigger("calciteTableInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteTableInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteTableInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteTableInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteTable");
})();

