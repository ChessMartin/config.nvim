-- lua/yourname/core/options.lua

local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Tabs & indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true    -- spaces instead of tabs
opt.smartindent = true

-- Line wrapping
opt.wrap = false

-- Search
opt.ignorecase = true
opt.smartcase = true    -- case sensitive if uppercase used
opt.hlsearch = false    -- no persistent highlight after search
opt.incsearch = true    -- highlight as you type

-- Appearance
opt.termguicolors = true
opt.background = "light"
opt.signcolumn = "yes"  -- always show, prevents layout shifts
opt.cursorline = true
opt.scrolloff = 8       -- keep 8 lines above/below cursor
opt.sidescrolloff = 8

-- Splits
opt.splitright = true   -- vertical splits go right
opt.splitbelow = true   -- horizontal splits go below

-- Clipboard
opt.clipboard = "unnamedplus" -- use system clipboard

-- Backspace
opt.backspace = "indent,eol,start"

-- Swap & undo
opt.swapfile = false
opt.backup = false
opt.undofile = true     -- persistent undo across sessions
opt.undodir = os.getenv("HOME") .. "/.vim/undodir"

-- Performance
opt.updatetime = 50     -- faster completion & gitsigns
opt.timeoutlen = 300    -- faster which-key popup

-- Misc
opt.mouse = "a"
opt.showmode = false    -- mode shown by statusline instead
opt.completeopt = "menuone,noinsert,noselect"
opt.iskeyword:append("-") -- treat hyphenated words as one word
opt.fillchars:append({ eob = " " }) -- hide ~ on empty lines
