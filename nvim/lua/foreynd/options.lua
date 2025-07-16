local opt = vim.opt

local options = {
	number = true,              -- Enable line numbers
	relativenumber = true,      -- Enable relative line numbers
	shiftwidth = 2,             -- Number of spaces for indentation (corrected from true)
	tabstop = 2,                -- Number of spaces for a tab
	expandtab = true,           -- Convert tabs to spaces
	autoindent = true,          -- Copy indent from current line when starting a new line
	wrap = false,               -- Disable line wrapping
	textwidth = 80,             -- Maximum width of text
	clipboard = "unnamedplus",  -- Sync with system clipboard
	ignorecase = true,          -- Case-insensitive searching
	smartcase = true,           -- Case-sensitive if search contains uppercase
	incsearch = true,           -- Incremental search
	hlsearch = true,            -- Highlight search matches
	termguicolors = true,       -- Enable 24-bit RGB colors
	mouse = "a",                -- Enable mouse support in all modes
}

-- Loop through options and assign them
for key, value in pairs(options) do
	opt[key] = value
end
