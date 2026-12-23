-- ============================================================================
-- Plugins
-- ============================================================================

require("nvimtmuxnav").setup {
  keybindings = {
    left = "<C-e>h",
    down = "<C-e>j",
    up = "<C-e>k",
    right = "<C-e>l",
  }
}

-- navarasu/onedark.nvim
require("onedark").setup {
  -- Choose between "dark", "darker", "cool", "deep", "warm", "warmer", and
  -- "light"
  style = "cool",
  transparent = true, -- Show/hide background

  colors = {
    bright_purple = "#c678dd",
  },

  highlights = {
    CurSearch = {fg = "$bg0", bg = "$bright_purple"},
    IncSearch = {fg = "$bg0", bg = "$bright_purple"},
    Search = {fg = "$bg0", bg = "$cyan"},
  },

  diagnostics = {
    darker = false,
    background = false,
  }
}
require("onedark").load()


-- ============================================================================
-- Options
-- ============================================================================

-- Number of spaces that a <Tab> counts for.
vim.opt.tabstop = 4

-- Number of spaces a <Tab> appears to be.
vim.opt.softtabstop = 2

-- Number of spaces to use for each step of (auto)indent.
vim.opt.shiftwidth = 2

-- Use the appropriate number of spaces to insert a <Tab>. To insert a real tab
-- when `expandtab` is on, use CTRL-V<Tab>.
vim.opt.expandtab = true

-- Copy indent from current line when starting a new line.
vim.opt.autoindent = true

-- Write the contents of the file, if it has been modified, on each :next
-- :rewind, :last, :first, :previous, :stop, :suspend, :tag, :!, :make, CTRL-]
-- and CTRL-^ command.
vim.opt.autowrite = true

-- Display line numbers.
vim.opt.number = true

-- Highlight the text line of the cursor with CursorLine `hl-CursorLine`.
vim.opt.cursorline = true

-- When a bracket is inserted, briefly jump to the matching one. The time to
-- show the match can be set with `matchtime`. The `matchpairs` option can be
-- used to specify the characters to show matches for.
vim.opt.showmatch = true

-- Ignore case in search patterns. Also used when searching in the tags file.
vim.opt.ignorecase = true

-- Override the `ignorecase` option if the search pattern contains uppercase
-- characters.
vim.opt.smartcase = true

-- When there is a previous search pattern, highlight all its matches. The
-- `hl-Search` highlight group determines the highlighting.
vim.opt.hlsearch = true

-- While typing a search command show matches for the pattern as typed so
-- far. You can use CTRL-G and CTRL-T to move to the next or previous match.
vim.opt.incsearch = true

-- Show (partial) command in the last line of the screen.
vim.opt.showcmd = true

-- Enables "enhanced mode" of command-line completion. When user hits <Tab> (or
-- `wildchar`) to invoke completion, the possible matches are shown in a menu
-- just above the command-line, with the first match highlighted. `hl-WildMenu`
-- highlights the current match.
vim.opt.wildmenu = true

-- Completion mode that is used for the character specified with `wildchar`.
vim.opt.wildmode = {"longest", "full"}

-- Only show status line if there are at least two windows.
vim.opt.laststatus = 1

-- The screen will not be redrawn while executing macros, registers, and other
-- commands that have not been typed.
vim.opt.lazyredraw = true

-- Useful to see the difference between tabs and spaces and for trailing
-- whilespace. Further changed by the `listchars` option.
vim.opt.list = true

-- Strings to use in `list` mode.
vim.opt.listchars = {
  tab = "| ",
  trail = "·",
  precedes = "<",
  extends = ">"
}

-- Time in milliseconds to wait for a mapped sequence to complete.
vim.opt.timeoutlen = 500

-- Splitting a window will put the new window below the current one.
vim.opt.splitbelow = true

-- Splitting a window will put the new window right of the current one.
vim.opt.splitright = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 99999

-- Set how automatic formatting is done. See `:help fo-table`.
vim.opt.formatoptions = "tcrqljp"

-- Disable mouse
vim.opt.mouse = ""

-- Enable 24-bit RGB color.
vim.opt.termguicolors = true

-- Save undo history.
vim.opt.undofile = true

-- Controls the alignment and display order of items in the popup menu during
-- Insert mode completion.
vim.opt.completeopt = {"menuone", "noinsert", "popup", "fuzzy"}

-- Set the default listing style to tree style listing.
vim.g.netrw_liststyle = 3


-- ============================================================================
-- Key Bindings
-- ============================================================================

-- Set <leader> to "\".
vim.g.mapleader = [[\]]

-- Save buffer.
vim.keymap.set("n", "<leader><leader>", ":write<cr>", {desc = "Save buffer"})

-- Save buffer and quit.
vim.keymap.set("n", "<leader>x", vim.cmd.exit, {desc = "Save and quit"})

-- Quit.
vim.keymap.set("n", "<leader>q", vim.cmd.quit, {desc = "Quit"})

-- Force quit.
vim.keymap.set("n", "<leader>Q", function()
  vim.cmd.quit { bang = true }
end, {desc = "Force quit"})

-- Toggle hlsearch.
vim.keymap.set("n", "<leader>h", function()
  local hlsearch = vim.v.hlsearch
  if hlsearch == 1 then
    vim.cmd("nohlsearch")
  else
    vim.opt.hlsearch = true
  end
end, {desc = "Toggle hlsearch"})

-- Run make.
vim.keymap.set("n", "<leader>m", ":make<cr>", {desc = "Run make"})

-- Reload config.
vim.keymap.set("n", "<leader>r", function()
  local config = vim.fn.expand("$MYVIMRC")
  local hlsearch = vim.v.hlsearch

  vim.cmd("luafile " .. config)

  if hlsearch == 0 then
    vim.cmd("nohlsearch")
  end

  print(config)
end, {desc = "Reload config"})

-- Sort selection
vim.keymap.set("v", "<leader>s", ":sort<CR><ESC>", {desc = "Sort selection"})

-- Set `textwidth`.
vim.keymap.set("n", "<leader>w", function ()
  local textwidth = 0

  if vim.v.count ~= 0 then
    textwidth = vim.v.count
  elseif vim.api.nvim_buf_get_option(0, "textwidth") == 0 then
    textwidth = 79
  end

  vim.api.nvim_buf_set_option(0, "textwidth", textwidth)

  print("textwidth=" .. textwidth)
end, {desc = "Set textwidth"})

-- Navigate through wrapped lines.
vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")

-- Navigate tabs
vim.keymap.set("n", "<C-n>", vim.cmd.tabnext, {desc = "Go to next tab"})
vim.keymap.set("n", "<C-p>", vim.cmd.tabprev, {desc = "Go to previous tab"})

-- "jk" to escape.
vim.keymap.set("i", "jk", "<esc>")

-- Ctrl-Backspace to backward-kill-word.
vim.keymap.set("i", "<C-H>", "<C-W>")

-- Autocomplete braces.
vim.keymap.set("i", "{J", "{<CR>}<ESC>O", {desc = "Autocomplete braces"})

-- Autocomplete parentheses.
vim.keymap.set("i", "(J", "(<CR>)<ESC>O", {desc = "Autocomplete parentheses"})


-- ============================================================================
-- Highlight Groups
-- ============================================================================

-- Highlight trailing whitespace.
vim.api.nvim_set_hl(0, "TrailingWhitespace", {ctermfg = "red", fg = "red"})
vim.fn.matchadd("TrailingWhitespace", [[\v\s+$]])


-- ============================================================================
-- Autocmds
-- ============================================================================

local function restore_cursor()
  -- `"` holds the cursor position of the current buffer when last exited.
  local row, col = unpack(vim.api.nvim_buf_get_mark(0, [["]]))
  local num_lines = vim.api.nvim_buf_line_count(0)

  if row > num_lines then
    row, col = num_lines, 0
  end

  vim.api.nvim_win_set_cursor(0, {row, col})
end

vim.api.nvim_create_autocmd({"BufReadPost"}, {callback = restore_cursor})

vim.api.nvim_create_autocmd({"LspAttach"}, {
  callback = function(args)
    vim.lsp.completion.enable(true, args.data.client_id, args.buf, {autotrigger = true})

    -- LSP bindings.
    vim.keymap.set(
      "n", "gd", vim.lsp.buf.definition, {buffer = true, desc = "Go to definition"}
    )
    vim.keymap.set(
      "n", "K", vim.lsp.buf.hover, {buffer = true, desc = "Hover"}
    )
    vim.keymap.set(
      "n", "<leader>e", vim.diagnostic.open_float, {buffer = true, desc = "Open diagnostics"}
    )
    vim.keymap.set(
      "i", "<C-l>", vim.lsp.completion.get, {buffer = true, desc = "Trigger LSP completion"}
    )
  end
})
