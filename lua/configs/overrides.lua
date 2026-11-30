local M = {}

M.gitsigns = {
  on_attach = function(bufnr)
    local gitsigns = require('gitsigns')

    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      vim.keymap.set(mode, l, r, opts)
    end

    -- Navigation
    map('n', ']c', function()
      if vim.wo.diff then
        vim.cmd.normal({ ']c', bang = true })
      else
        gitsigns.nav_hunk('next')
      end
    end)

    map('n', '[c', function()
      if vim.wo.diff then
        vim.cmd.normal({ '[c', bang = true })
      else
        gitsigns.nav_hunk('prev')
      end
    end)

    -- Actions
    map('n', '<leader>hs', gitsigns.stage_hunk)
    map('n', '<leader>hr', gitsigns.reset_hunk)

    map('v', '<leader>hs', function()
      gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
    end)

    map('v', '<leader>hr', function()
      gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
    end)

    map('n', '<leader>hS', gitsigns.stage_buffer)
    map('n', '<leader>hR', gitsigns.reset_buffer)
    map('n', '<leader>hp', gitsigns.preview_hunk)
    map('n', '<leader>hi', gitsigns.preview_hunk_inline)

    map('n', '<leader>hb', function()
      gitsigns.blame_line({ full = true })
    end)

    map('n', '<leader>hd', gitsigns.diffthis)

    map('n', '<leader>hD', function()
      gitsigns.diffthis('~')
    end)

    map('n', '<leader>hQ', function() gitsigns.setqflist('all') end)
    map('n', '<leader>hq', gitsigns.setqflist)

    -- Toggles
    map('n', '<leader>tb', gitsigns.toggle_current_line_blame)
    map('n', '<leader>td', gitsigns.toggle_deleted)
    map('n', '<leader>tw', gitsigns.toggle_word_diff)

    -- Text object
    map({ 'o', 'x' }, 'ih', gitsigns.select_hunk)
  end
}

M.autopairs = {
  {
    fast_wrap = {
      -- map = '<M-e>',
      -- chars = { '{', '[', '(', '"', "'" },
      -- pattern = [=[[%'%"%>%]%)%}%,]]=],
      -- end_key = 'e',
      -- before_key = 'h',
      -- after_key = 'l',
      -- cursor_pos_before = true,
      -- avoid_move_to_end = true, -- stay for direct end_key use
      -- keys = 'qwertyuiopzxcvbnmasdfghjkl',
      manual_position = false,
      -- highlight = 'Search',
      -- highlight_grey = 'Comment'
    },
  },
}

M.imgclip = {
  default = {
    extension = "jpg",
    file_name = "%Y-%m-%d-%H-%M-%S",
    relative_to_current_file = true,
    prompt_for_file_name = false,
    use_cursor_in_template = false,
    insert_mode_after_paste = false,

    filetypes = {
      markdown = {
        template = "![$LABEL]($FILE_PATH)",
      },
      typst = {
        template = "#image($FILE_PATH)",
      },
      typ = {
        extension = "png"
      }
    },
  },
}

M.context = {
  max_lines = 5, -- How many lines the window should span. Values <= 0 mean no limit.
  separator = "·",
}

M.aerial = {
  backends = {
    ["_"] = { "treesitter", "lsp" },
  },
  filter_kind = {
    ["_"] = false,
  },
  icons = {
    markdown = { Interface = "" },
    tex = { Method = "" },
  },
  guides = {
    whitespace = " ",
  },
}

M.copilotchat = {
  debug = false,
  question_header = "**>**",
  answer_header = "**<**",
  error_header = "**!!!**",
  separator = " ",

  show_folds = false,
  show_help = false,
  auto_insert_mode = false,

  context = "buffers",
  -- See Configuration section for rest
  -- window = {
  --   layout = "float",
  --   border = "rounded",
  -- },
}

M.copilot = {
  suggestion = { enabled = false },
  panel = { enabled = false },
  filetypes = {
    terminal = false,
    lazy = false,
    mason = false,
    lspinfo = false,
    TelescopePrompt = false,
    TelescopeResults = false,
    nvdash = false,
    nvcheatsheet = false,
    NvimTree = false,
    aerial = false,
    markdown = true,
  },
}

M.treesitter = {
  matchup = {
    enable = true,
    disable = { "c", "ruby", "help" },
    disable_virtual_text = true,
  },
  ensure_installed = {
    "lua",
    "luadoc",
    "printf",
    "vim",
    "vimdoc",
    "query",
    -- lua stuff
    "lua",
    --- note taking stuff
    "markdown",
    "markdown_inline",
    "latex",
    "diff",
  },
  indent = {
    enable = true,
    -- disable = {
    --   "python"
    -- },
  },
  highlight = {
    enable = true,
    disable = { "latex" },
  },
  textobjects = {
    select = {
      lookahead = true,
      enable = true,
    },
    move = {
      enable = true,
      goto_next_start = {
        ["))"] = "@latex.outer",
      },
      goto_previous_start = {
        ["(("] = "@latex.outer",
      },
    },
  },
  playground = {
    enable = true,
    disable = {},
    updatetime = 25,         -- Debounced time for highlighting nodes in the playground from source code
    persist_queries = false, -- Whether the query persists across vim sessions
    keybindings = {
      toggle_query_editor = "o",
      toggle_hl_groups = "i",
      toggle_injected_languages = "t",
      toggle_anonymous_nodes = "a",
      toggle_language_display = "I",
      focus_language = "f",
      unfocus_language = "F",
      update = "R",
      goto_node = "<cr>",
      show_help = "?",
    },
  },
}

M.telescope = {
  defaults = {
    -- layout_strategy = "flex",
    layout_config = {},
    theme = "ivy",
    border = true,
    preview = {
      filesize_limit = 0.1,
      highligh_limit = 0.1,
      timeout = 100,
    },
  },
  extensions_list = { "themes", "workspaces", "aerial", "symbols" },
  extensions = {
    file_browser = {},
  },
}

M.telescopefb = function()
  require("telescope").load_extension("file_browser")
  local fb = require("telescope").extensions.file_browser.actions
  local select_one_or_multi = function(prompt_bufnr)
    local picker = require("telescope.actions.state").get_current_picker(prompt_bufnr)
    local multi = picker:get_multi_selection()
    if not vim.tbl_isempty(multi) then
      require("telescope.actions").close(prompt_bufnr)
      for _, j in pairs(multi) do
        if j.path ~= nil then
          vim.cmd(string.format("%s %s", "edit", j.path))
        end
      end
    else
      require("telescope.actions").select_default(prompt_bufnr)
    end
  end
  require("telescope").setup({
    extensions = {
      file_browser = {
        initial_mode = "normal",
        layout_config = { height = 0.4 },
        theme = "ivy",
        hijack_netrw = false,
        grouped = true,
        select_buffer = true,
        hide_parent_dir = true,
        quiet = true,
        dir_icon = "󰉋",
        dir_icon_hl = "@function",
        display_stat = {},
        git_status = true,
        respect_gitignore = true,
        prompt_path = true,
        hidden = false,
        mappings = {
          ["i"] = {
            ["<C-a>"] = fb.create,
            ["<C-e>"] = fb.rename,
            ["<C-x>"] = fb.move,
            ["<C-l>"] = select_one_or_multi,
            ["<C-h>"] = fb.goto_parent_dir,
            ["<C-g>"] = fb.toggle_respect_gitignore,
            ["<C-.>"] = fb.toggle_hidden,
          },
          ["n"] = {
            a = fb.create,
            e = fb.rename,
            x = fb.move,
            l = select_one_or_multi,
            h = fb.goto_parent_dir,
            c = fb.copy,
            g = fb.toggle_respect_gitignore,
            ["."] = fb.toggle_hidden,
          },
        },
      },
    },
  })
end

M.workspaces = {
  cd_type = "tab",
  hooks = {
    open = function(name, _)
      if name == "cp" then
        require("competitest").setup()
        return false
      end
    end,
  },
}

M.blankline = {
  scope = {
    show_start = false,
    show_end = false,
  },
}

local cmp = require("cmp")
M.cmp = {
  filetypes = {
    typst = {
      sources = {
        {
          name = "buffer",
          option = {
            keyword_pattern = "[[:alpha:]_][[:alnum:]_-]*"
          }
        },
        { name = "luasnip" },
        { name = "copilot" },
        { name = "nvim_lsp" },
      }
    },
    lua = {
      sources = {
        { name = "nvim_lua" },
      }
    },
  },
  sources = {
    {
      name = "buffer",
      option = {
        keyword_pattern = [==[\\\?\%([^ ()&$,*{}\\]\+\)\%(\({[^{}]*}\)\|[^ ()$,*{}\\]*\)*]==],
        -- `[[\%(-\?\d\+\%(\.\d\+\)\?\|\h\w*\%([\-.]\w*\)*\)]]`
      },
    },
    { name = "luasnip" },
    { name = "copilot" },
    { name = "nvim_lsp" },
    { name = "async_path" },
  },
  mapping = {
    ["<Tab>"] = cmp.mapping(function(fallback)
      if require("luasnip").expand_or_jumpable() then
        vim.fn.feedkeys(vim.api.nvim_replace_termcodes("<Plug>luasnip-expand-or-jump", true, true, true), "")
      else
        fallback()
      end
    end, { "i", "s" }),

    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if require("luasnip").jumpable(-1) then
        vim.fn.feedkeys(vim.api.nvim_replace_termcodes("<Plug>luasnip-jump-prev", true, true, true), "")
      else
        fallback()
      end
    end, { "i", "s" }),

    ["<C-Space>"] = cmp.mapping.complete(),
  },
}

return M
