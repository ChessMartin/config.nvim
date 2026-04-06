return {
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false, -- load immediately so it can replace netrw
    opts = {
      default_file_explorer = true,
      delete_to_trash = true,
      skip_confirm_for_simple_edits = true,
      view_options = {
        show_hidden = true,
      },
      float = {
        padding = 2,
        max_width = 90,
        max_height = 30,
      },
    },
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
      { "<leader>-", "<cmd>Oil --float<cr>", desc = "Open oil (float)" },
    },
  },

  -- Telescope: fuzzy find everything
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make", -- requires make and gcc
      },
    },
    cmd = "Telescope",
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>",                desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>",                 desc = "Live grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>",                   desc = "Buffers" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>",                  desc = "Recent files" },
      { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>",      desc = "Document symbols" },
      { "<leader>fw", "<cmd>Telescope grep_string<cr>",               desc = "Grep word under cursor" },
      { "<leader>fc", "<cmd>Telescope git_commits<cr>",               desc = "Git commits" },
      { "<leader>/",  "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Fuzzy find in buffer" },
    },
    config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")

      telescope.setup({
        defaults = {
          path_display = { "truncate" },
          sorting_strategy = "ascending",
          layout_config = {
            horizontal = { prompt_position = "top", preview_width = 0.55 },
          },
          mappings = {
            i = {
              ["<C-k>"] = actions.move_selection_previous,
              ["<C-j>"] = actions.move_selection_next,
              ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
              ["<esc>"] = actions.close,
            },
          },
        },
        pickers = {
		find_files = {
		  hidden = true,
		  find_command = { "rg", "--files", "--hidden", "--glob", "!.git" },
		}
        },
      })

      telescope.load_extension("fzf")
    end,
  },

  -- Harpoon: instant jump to pinned files
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = function()
      local harpoon = require("harpoon")
      return {
        { "<leader>a",  function() harpoon:list():add() end,     desc = "Harpoon add file" },
        { "<C-e>",      function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, desc = "Harpoon menu" },
        { "<C-h>",      function() harpoon:list():select(1) end, desc = "Harpoon file 1" },
        { "<C-j>",      function() harpoon:list():select(2) end, desc = "Harpoon file 2" },
        { "<C-k>",      function() harpoon:list():select(3) end, desc = "Harpoon file 3" },
        { "<C-l>",      function() harpoon:list():select(4) end, desc = "Harpoon file 4" },
        { "[h",         function() harpoon:list():prev() end,    desc = "Harpoon prev" },
        { "]h",         function() harpoon:list():next() end,    desc = "Harpoon next" },
      }
    end,
    config = function()
      require("harpoon"):setup({
        settings = {
          save_on_toggle = true,
          sync_on_ui_close = true,
        },
      })
    end,
  },
}
