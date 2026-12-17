vim.env.CC = "C:/MinGW/bin/gcc.exe"

require("nvim-treesitter").install({
    "cpp",
    "c",
    "lua",
    "python",
    "rust"
})

-- Enable highlighting
vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "cpp",
        "c",
        "lua",
        "python",
        "rust"
    },
    callback = function()
        vim.treesitter.start()
    end,
})
