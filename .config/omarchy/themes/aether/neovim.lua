return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#212337", -- Default background
                base01 = "#626289", -- Lighter background (status bars)
                base02 = "#212337", -- Selection background
                base03 = "#626289", -- Comments, invisibles
                base04 = "#B9EFFF", -- Dark foreground
                base05 = "#ffffff", -- Default foreground
                base06 = "#ffffff", -- Light foreground
                base07 = "#B9EFFF", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#AE89FF", -- Variables, errors, red
                base09 = "#ede5ff", -- Integers, constants, orange
                base0A = "#47ffa9", -- Classes, types, yellow
                base0B = "#38ff9f", -- Strings, green
                base0C = "#75faff", -- Support, regex, cyan
                base0D = "#5053FB", -- Functions, keywords, blue
                base0E = "#A189FA", -- Keywords, storage, magenta
                base0F = "#a3ffd4", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
