// Custom Shiny input binding for calcite-action
(function () {
  const binding = new Shiny.InputBinding();

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-action");
    },

    getId: function (el) {
      return el.id;
    },

    getValue: function (el) {
      // Initialize click counter if needed
      if (el._clickCount === undefined) {
        el._clickCount = 0;
      }

      return {
        active: el.active,
        alignment: el.alignment,
        appearance: el.appearance,
        compact: el.compact,
        disabled: el.disabled,
        icon: el.icon,
        indicator: el.indicator,
        label: el.label,
        loading: el.loading,
        scale: el.scale,
        text: el.text,
        textEnabled: el.textEnabled,
        clicks: el._clickCount
      };
    },

    setValue: function (el, data) {
      Object.entries(data).forEach(([key, value]) => {
        if (key !== 'clicks') {
          el[key] = value;
        }
      });
      $(el).trigger("calciteActionInputBinding:updated");
    },

    subscribe: function(el, callback) {
      // Listen for click events
      $(el).on("click.calciteActionInputBinding", function () {
        // Increment click counter
        el._clickCount = (el._clickCount || 0) + 1;

        const currentValue = binding.getValue(el);

        // Send to Shiny with priority event
        // This creates input$id as a list with all properties accessible as input$id$property
        if(el._clickCount > 1) {
          Shiny.setInputValue(el.id, currentValue, { priority: "event" });
        }

        callback(true);
      });

      // Listen for update events (from server)
      $(el).on("calciteActionInputBinding:updated", function () {
        const currentValue = binding.getValue(el);

        // Update the input value without priority
        Shiny.setInputValue(el.id, currentValue);

        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteActionInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteAction");
})();
