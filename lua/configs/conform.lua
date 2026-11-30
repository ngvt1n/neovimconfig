local options = {
  formatters_by_ft = {
    json = { "biome" },
    typescriptreact = { "biome" },
    typescript = { "biome" },
    css = { "biome" },
    html = { "biome" },
    lua = { "lua_ls", lsp_format = "fallback" },
    java = { "clang-format" },
    cpp = { "clang-format" },
    c = { "clang-format-c" },
    python = { "ruff_format" },
    vhdl = { "vsg", "vhdl-style-guide"},
    vhd = { "vsg", "vhdl-style-guide"}
  },
  formatters = {
    ["clang-format-c"] = {
      command = "clang-format",
      args = '--style="{BasedOnStyle: llvm, UseTab: Always, IndentWidth: 4, TabWidth: 4}"',
    },
    biome = {
      command = "bun",
      stdin = true,
      args = function(self, ctx)
        if self:cwd(ctx) then
          return { "run", "biome", "format", "--stdin-file-path", "$FILENAME" }
        end
        -- only when biome.json{,c} don't exist
        return {
          "run",
          "biome",
          "format",
          "--stdin-file-path",
          "$FILENAME",
          "--indent-style",
          vim.bo[ctx.buf].expandtab and "space" or "tab",
          "--indent-width",
          ctx.shiftwidth,
        }
      end,
      cwd = require('conform.util').root_file({
        "biome.json",
        "biome.jsonc",
        ".biome.json",
        ".biome.jsonc",
      }),
    },
  },
  default_format_opts = {
    lsp_format = "never",
  }
  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options
