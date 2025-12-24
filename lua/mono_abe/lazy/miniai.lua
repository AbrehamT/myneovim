return {
  {
    "echasnovski/mini.ai",
    version = false, -- use latest
    event = "VeryLazy",
    config = function()
      require("mini.ai").setup({
        -- Default mappings:
        --  a<obj> = "around", i<obj> = "inside"
        -- Examples: vaa (around argument), cia (change inside argument)
        n_lines = 500,

        -- Optional: more intuitive argument object name "a"
        custom_textobjects = {
          -- "a" = argument/parameter (provided by mini.ai itself via treesitter/indent heuristics)
          -- You can add more later.
        },
      })
    end,
  },
}

