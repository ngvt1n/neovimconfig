require "nvchad.mappings"

local map = vim.keymap.set
local unmap = vim.keymap.del

map("n", ";", ":", { desc = "CMD enter command mode" })
map("n", ";", ":", { desc = "Enter command mode", nowait = true })

-- navigation mappings
map("n", "<leader>wo", "<cmd> Telescope workspaces <CR>", { desc = "Open workspace" })
map("n", "j", "gj")
map("n", "k", "gk")
-- unmap({ "n", "v" }, "[[")

-- editing mappings
map({ "n", "v", "i" }, "<C-Left>", "<cmd>tabn<cr>", { desc = "Next tab" })
map({ "n", "v", "i" }, "<C-Right>", "<cmd>tabp<cr>", { desc = "Previous tab" })

-- move line down/up
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move line up" })
map("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line down" })
map("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line up" })
map("i", "<A-j>", "<Esc>:m .-2<CR>==gi", { desc = "move line down" })
map("i", "<A-j>", "<Esc>:m .+1<CR>==gi", { desc = "move line up" })

-- copy line down/up
map("v", "<A-S-j>", ":co '><CR>V'[=gv", { desc = "copy line down" })
map("v", "<A-S-k>", ":co '><CR>Vgv=gv", { desc = "copy line up" })
map("n", "<A-S-k>", ":t .-1<CR>==", { desc = "Copy line down" })
map("n", "<A-S-j>", ":t .<CR>==", { desc = "Copy line up" })

map("n", "<A-->", "<C-w><", { desc = "" })
map("n", "<A-=>", "<C-w>>", { desc = "" })

map("n", "dac", "V%d", { desc = "Delete comment" })

-- markdown
map("v", "<leader>b", function()
	local start_pos = vim.fn.getpos("'<")
	local end_pos = vim.fn.getpos("'>")
	vim.cmd('normal! "zy')
	local selected = vim.fn.getreg("z")
	local trimmed = vim.trim(selected)
	local bold_text = "*" .. trimmed .. "*" .. (selected == trimmed and "" or " ")
	vim.fn.setreg("z", bold_text)
	vim.cmd('normal! gv"zp')
	vim.fn.setpos("'<", start_pos)
	vim.fn.setpos("'>", end_pos)
end, { desc = "Bold selected text in markdown" })

map("v", "<C-i>", function()
	local start_pos = vim.fn.getpos("'<")
	local end_pos = vim.fn.getpos("'>")
	vim.cmd('normal! "zy')
	local selected = vim.fn.getreg("z")
	local trimmed = vim.trim(selected)
	local bold_text = "_" .. trimmed .. "_" .. (selected == trimmed and "" or " ")
	vim.fn.setreg("z", bold_text)
	vim.cmd('normal! gv"zp')
	vim.fn.setpos("'<", start_pos)
	vim.fn.setpos("'>", end_pos)
end, { desc = "italic selected text in markdown" })
-- other mappings
map("n", "<leader>th", "<cmd>lua require('base46').toggle_theme()<cr>", { desc = "Toggle theme" })

-- terminal mappings
-- map({ "n" }, "<leader>v", function()
--   require("nvchad.term").toggle { cmd = "cmd /k", pos = "vsp", id = "vtoggleTerm", size = 0.3 }
-- end, { desc = "Terminal Toggleable vertical term" })
--
-- map({ "n" }, "<leader>h", function()
--   print "hello"
--   require("nvchad.term").toggle { cmd = "cmd /k", pos = "sp", id = "htoggleTerm", size = 0.3 }
-- end, { desc = "Terminal New horizontal term" })

map("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Terminal go up" })
map("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Terminal go left" })
map("t", "<C-n>", "<C-\\><C-n>", { desc = "Exit terminal mode", nowait = true })
map("t", "<Esc>", function() -- workaround for normal-terminal mode
    vim.cmd "q"
end, { desc = "Close terminal" })

--- remove default mappings
-- unmap({ "n", "t" }, "<A-h>")
-- unmap({ "n", "t" }, "<A-v>")
unmap("n", "<C-n>")
unmap("n", "<leader>wk")
unmap("n", "<leader>wK")
unmap("n", "<leader>e")
-- unmapping terminal mappings
unmap("n", "<leader>h")
unmap("n", "<leader>v")

--- redefine default mappings
map("n", "<leader>e", "<cmd>Telescope file_browser<cr>")
map("n", "<space>fb", "<cmd>Telescope file_browser path=%:p:h select_buffer=true<CR>")

map("i", "<C-n>", "<Plug>luasnip-next-choice", {})
map("i", "<C-p>", "<Plug>luasnip-prev-choice", {})

map("n", "))", "<CMD>lua require('mini.ai').move_cursor('left', 'a', 'm', {search_method='next'})<CR>")
map("n", "((", "<CMD>lua require('mini.ai').move_cursor('left', 'a', 'm', {search_method='prev'})<CR>")
map("n", "}}", "<CMD>lua require('mini.ai').move_cursor('left', 'a', 'M', {search_method='next'})<CR>")
map("n", "{{", "<CMD>lua require('mini.ai').move_cursor('left', 'a', 'M', {search_method='prev'})<CR>")

map("n", "<Leader>L",
  function ()
    require("luasnip.loaders.from_lua").lazy_load({paths = "./lua/snippetsmath"})
    print "Math snippets loaded 👍"
  end
)

map({'n', 'i'}, '<A-S-i>', function()
  os.execute('start wt -d "' .. vim.fn.getcwd() .. '"')
end)

-- buffer stuff
map({'n', 'i'}, '<A-S-b>', function()
  local buf_filename = vim.api.nvim_buf_get_name(0):gsub('\\', '/')
  local buf_filepath = buf_filename:gsub('/.*$', '')
  os.execute('start wt -d "' .. buf_filepath .. '" nvim ' .. buf_filename)
end, { desc = "Open buffer in new window"})

map('n', '<A-S-Left>', function () require("nvchad.tabufline").move_buf(-1) end)
map('n', '<A-S-Right>', function () require("nvchad.tabufline").move_buf(1) end)
unmap({ "n", "x" }, "<leader>fm")
map({ "n", "x" }, "<leader>fm", function()
  require("conform").format()
end, { desc = "general format file" })
