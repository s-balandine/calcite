// Custom Shiny input binding for calcite-list-item
(function () {
  const binding = new Shiny.InputBinding();

  $.extend(binding, {
    find: function (scope) {
      return $(scope).find("calcite-list-item");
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
        closable: el.closable,
        closed: el.closed,
        description: el.description,
        disabled: el.disabled,
        dragDisabled: el.dragDisabled,
        expanded: el.expanded,
        iconEnd: el.iconEnd,
        iconFlipRtl: el.iconFlipRtl,
        iconStart: el.iconStart,
        label: el.label,
        metadata: el.metadata,
        messageOverrides: el.messageOverrides,
        selected: el.selected,
        sortHandleOpen: el.sortHandleOpen,
        topLayerDisabled: el.topLayerDisabled,
        unavailable: el.unavailable,
        value: el.value,
        clicks: el._clickCount
      };
    },

    setValue: function (el, data) {
      Object.entries(data).forEach(([key, value]) => {
        if (key !== 'clicks') {
          el[key] = value;
        }
      });
      $(el).trigger("calciteListItemInputBinding:updated");
    },

    subscribe: function(el, callback) {

      $(el).on("calciteListItemSelect.calciteListItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_select`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for list item expand event
      $(el).on("calciteListItemExpand.calciteListItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_expand`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for list item collapse event
      $(el).on("calciteListItemCollapse.calciteListItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_collapse`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for list item close event
      $(el).on("calciteListItemClose.calciteListItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_close`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for list item toggle event
      $(el).on("calciteListItemToggle.calciteListItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_toggle`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for sort handle events
      $(el).on("calciteListItemSortHandleBeforeOpen.calciteListItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_sort_handle_before_open`, currentValue, { priority: "event" });

        callback(true);
      });

      $(el).on("calciteListItemSortHandleOpen.calciteListItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_sort_handle_open`, currentValue, { priority: "event" });

        callback(true);
      });

      $(el).on("calciteListItemSortHandleBeforeClose.calciteListItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_sort_handle_before_close`, currentValue, { priority: "event" });

        callback(true);
      });

      $(el).on("calciteListItemSortHandleClose.calciteListItemInputBinding", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(`${el.id}_sort_handle_close`, currentValue, { priority: "event" });

        callback(true);
      });

      // Listen for click events on the list item.
      // A native capture listener is used because calcite-list-item renders its
      // content in a shadow DOM; this guarantees the click is received.
      if (el._listItemClickHandler) {
        el.removeEventListener("click", el._listItemClickHandler, true);
      }
      el._listItemClickHandler = function () {
        // Increment click counter
        el._clickCount = (el._clickCount || 0) + 1;

        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id + "_click", currentValue, { priority: "event" });

        callback(true);
      };
      el.addEventListener("click", el._listItemClickHandler, true);

      // Listen for update events (from server)
      $(el).on("calciteListItemInputBinding:updated", function () {
        const currentValue = binding.getValue(el);
        Shiny.setInputValue(el.id, currentValue);

        callback(false);
      });
    },

    unsubscribe: function (el) {
      $(el).off(".calciteListItemInputBinding");
      if (el._listItemClickHandler) {
        el.removeEventListener("click", el._listItemClickHandler, true);
        delete el._listItemClickHandler;
      }
    },

    receiveMessage: function (el, data) {
      this.setValue(el, data);
    },

    getState: function (el) {
      return this.getValue(el);
    }
  });

  Shiny.inputBindings.register(binding, "calcite.calciteListItem");
})();
