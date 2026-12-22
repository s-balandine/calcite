// Custom Shiny input binding for calcite-carousel
(function () {
  const binding = new Shiny.InputBinding();

  const properties = [
      "arrowType",
      "autoplay",
      "autoplayDuration",
      "controlOverlay",
      "disabled",
      "label",
      "messageOverrides",
      "paginationDisabled",
      "paginationPosition",
      "selectedItem"
    ];
  const events = [
      "calciteCarouselChange",
      "calciteCarouselPause",
      "calciteCarouselPlay",
      "calciteCarouselResume",
      "calciteCarouselStop"
    ];

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-carousel");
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
      $(el).trigger("calciteCarouselInputBinding:updated");
    },

    subscribe: function (el, callback) {
      events.forEach((event) => {
        $(el).on(`${event}.calciteCarouselInputBinding`, function () {
          const currentValue = binding.getValue(el);
          Shiny.setInputValue(el.id, currentValue);
          for (const [key, value] of Object.entries(currentValue)) {
            Shiny.setInputValue(`${el.id}_${key}`, { values: value });
          }
          callback(true);
        });
      });

      $(el).on("calciteCarouselInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);
        for (const [key, value] of Object.entries(currentValue)) {
          Shiny.setInputValue(`${el.id}_${key}`, { values: value });
        }
        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteCarouselInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteCarousel");
})();

