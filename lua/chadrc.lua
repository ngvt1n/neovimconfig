-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

local highlights = require "highlights"

M = {
  ui = {
    statusline = {
      theme = "default", -- default/vscode/vscode_colored/minimal
      separator_style = "round",
      order = { "cwd", "git", "%=", "lsp_msg", "diagnostics", "%=", "lsp", "cursor", "clock", "copilot" },
    },
    tabufline = {
      lazyload = false,
      order = { 'modes', 'spinner', 'buffers', 'tabs' },
      modules = {
        ---@type function|string[]
        faces = function()
          return {
            ["n"] = { "通常", "Normal" },
            ["no"] = { "通常 (no)", "Normal" },
            ["nov"] = { "通常 (nov)", "Normal" },
            ["noV"] = { "通常 (noV)", "Normal" },
            ["noCTRL-V"] = { "通常", "Normal" },
            ["niI"] = { "通常 i", "Normal" },
            ["niR"] = { "通常 r", "Normal" },
            ["niV"] = { "通常 v", "Normal" },
            ["nt"] = { "N-端末", "NTerminal" },
            ["ntT"] = { "NTERMINAL (ntT)", "NTerminal" },

            ["v"] = { "V-視覚", "Visual" },
            ["vs"] = { "視覚-CHAR (Ctrl O)", "Visual" },
            ["V"] = { "視覚-LINE", "Visual" },
            ["Vs"] = { "視覚-LINE", "Visual" },
            ["\22"] = { "視覚-BLOCK", "Visual" },

            ["i"] = { "入力", "Insert" },
            ["ic"] = { "入力 (completion)", "Insert" },
            ["ix"] = { "入力 completion", "Insert" },

            ["t"] = { "端末", "Terminal" },

            ["R"] = { "REPLACE", "Replace" },
            ["Rc"] = { "REPLACE (Rc)", "Replace" },
            ["Rx"] = { "REPLACEa (Rx)", "Replace" },
            ["Rv"] = { "V-REPLACE", "Replace" },
            ["Rvc"] = { "V-REPLACE (Rvc)", "Replace" },
            ["Rvx"] = { "V-REPLACE (Rvx)", "Replace" },

            ["s"] = { "SELECT", "Select" },
            ["S"] = { "S-LINE", "Select" },
            [""] = { "S-BLOCK", "Select" },
            ["c"] = { "コマンド", "Command" },
            ["cv"] = { "コマンド", "Command" },
            ["ce"] = { "コマンド", "Command" },
            ["cr"] = { "コマンド", "Command" },
            ["r"] = { "PROMPT", "Confirm" },
            ["rm"] = { "MORE", "Confirm" },
            ["r?"] = { "CONFIRM", "Confirm" },
            ["x"] = { "CONFIRM", "Confirm" },
            ["!"] = { "SHELL", "Terminal" },
          }
        end
      },
    },
    telescope = { style = "borderless" },
  },
  cheatsheet = { theme = "simple" },
  colorify = {
    enabled = true,
    mode = "bg", -- fg, bg, virtual
    highlight = { hex = true, lspvars = true },
  },
  base46 = {
    theme = require("ui.theme"), -- base16, tokyonight, onedark, gruvbox, catppuccino
    transparency = false,
    hl_override = highlights.override,
    hl_add = highlights.add,
  },
  mason = {
    pkgs = {
      -- lua stuff
      "lua-language-server",
      "stylua",

      -- web dev stuff
      "css-lsp",
      "html-lsp",
      "typescript-language-server",
      "prettier",

      -- c/cpp stuff
      "clangd",
      "clang-format",
      "glsl_analyzer",
      "rust_analyzer",

      -- python stuff
      "black",
      "pyright",

      -- java
      "jdtls",

      -- note-taking stuff
      -- "marksman",
    },
  },
  term = {
    float = {
      -- border = { '✀', '-', '\\', '|', '/', '-', '\\', '|' }
      ---@type string[]
      border = { '⬥', '⬥', '⬥', '║', '⬥', '⬥', '⬥', '║' }
    },
    base46_colors = true,
  },

}

return M
