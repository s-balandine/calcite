// Custom Shiny input binding for calcite-flow-item
(function () {
  const binding = new Shiny.InputBinding();

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-flow-item");
    },

    getId: function (el) {
      return el.id;
    },

    getValue: function (el) {
      return {
        closable: el.closable,
        closed: el.closed,
        collapsed: el.collapsed,
        collapseDirection: el.collapseDirection,
        collapsible: el.collapsible,
        description: el.description,
        disabled: el.disabled,
        heading: el.heading,
        headingLevel: el.headingLevel,
        icon: el.icon,
        iconFlipRtl: el.iconFlipRtl,
        loading: el.loading,
        menuOpen: el.menuOpen,
        overlayPositioning: el.overlayPositioning,
        scale: el.scale,
        selected: el.selected,
        topLayerDisabled: el.topLayerDisabled
      };
    },

    setValue: function (el, data) {
      Object.entries(data).forEach(([key, value]) => {
        el[key] = value;
      });
      $(el).trigger("calciteFlowItemInputBinding:updated");
    },

    subscribe: function(el, callback) {
      // Wait for component to be ready, then initialize
      const initializeValue = function () {
        const initialValue = binding.getValue(el);
        Shiny.setInputValue(el.id, initialValue);
      };

      if (el.componentOnReady) {
        el.componentOnReady().then(initializeValue);
      } else {
        // Fallback: wait a bit for component to initialize
        setTimeout(initializeValue, 100);
      }

      // Listen for flow item back event
      $(el).on("calciteFlowItemBack.calciteFlowItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_back`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for flow item close event
      $(el).on("calciteFlowItemClose.calciteFlowItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_close`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for flow item collapse event
      $(el).on("calciteFlowItemCollapse.calciteFlowItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_collapse`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for flow item expand event
      $(el).on("calciteFlowItemExpand.calciteFlowItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_expand`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for flow item scroll event
      $(el).on("calciteFlowItemScroll.calciteFlowItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_scroll`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for flow item toggle event
      $(el).on("calciteFlowItemToggle.calciteFlowItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_toggle`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for update events (from server)
      $(el).on("calciteFlowItemInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);

        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteFlowItemInputBinding");
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteFlowItem");
})();
