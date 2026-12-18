local M = {}
function M.setup()
    require("config.options")
    require("config.mappings")
    require("config.lazy")
    require("config.lsp")
    require("config.nvimtree")
    require("config.treesitter")
    require("config.telescope")
    require("config.autocommands")

end

M.setup()

return M
