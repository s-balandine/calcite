// Custom Shiny input binding for calcite-meter
(function () {
  const binding = new Shiny.InputBinding();

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-meter");
    },

    getId: function (el) {
      return el.id;
    },

    getValue: function (el) {
      return {
        value: el.value,
        min: el.min,
        max: el.max,
        low: el.low,
        high: el.high,
        appearance: el.appearance,
        disabled: el.disabled,
        fillType: el.fillType,
        groupSeparator: el.groupSeparator,
        label: el.label,
        numberingSystem: el.numberingSystem,
        rangeLabels: el.rangeLabels,
        rangeLabelType: el.rangeLabelType,
        scale: el.scale,
        unitLabel: el.unitLabel,
        valueLabel: el.valueLabel,
        valueLabelType: el.valueLabelType
      };
    },

    setValue: function (el, data) {
      Object.entries(data).forEach(([key, value]) => {
        el[key] = value;
      });
      $(el).trigger("calciteMeterInputBinding:updated");
    },

    subscribe: function(el, callback) {
      // Listen for server-side updates
      $(el).on("calciteMeterInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);

        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteMeterInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteMeter");
})();
