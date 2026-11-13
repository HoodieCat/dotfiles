	require('mini.indentscope').setup{
		symbol = "|",
		draw = {
			animation = require('mini.indentscope').gen_animation.none()
		}
	}
	require('mini.surround').setup{}
	require('mini.pairs').setup{}
	require('mini.tabline').setup{
	}
	require('mini.icons').setup{
	}
	local function set_tabline_hl()
		--mini.tabline using catppuccin-mocha colorscheme
    local hl = vim.api.nvim_set_hl
    hl(0, "MiniTablineCurrent", {
        fg = "#1e1e2e",
        bg = "#89b4fa",
        bold = true,
    })

    hl(0, "MiniTablineVisible", {
        fg = "#cdd6f4",
        bg = "#45475a",
    })

    hl(0, "MiniTablineHidden", {
        fg = "#bac2de",
        bg = "#313244",
    })

    hl(0, "MiniTablineModifiedCurrent", {
        fg = "#1e1e2e",
        bg = "#f9e2af",
        bold = true,
    })

    hl(0, "MiniTablineModifiedVisible", {
        fg = "#a6e3a1",
        bg = "#45475a",
    })

    hl(0, "MiniTablineModifiedHidden", {
        fg = "#a6e3a1",
        bg = "#313244",
    })

    -- Empty space
    hl(0, "MiniTablineFill", {
        bg = "#181825",
    })

    -- Tabpage information
    hl(0, "MiniTablineTabpagesection", {
        fg = "#89b4fa",
        bg = "#313244",
        bold = true,
    })

    -- Truncation indicators
    hl(0, "MiniTablineTrunc", {
        fg = "#f9e2af",
        bg = "#181825",
    })
end
set_tabline_hl()


