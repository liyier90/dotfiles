-- Cannot be lazy loaded
return {
  "nvim-treesitter/nvim-treesitter",
  commit = "bd2f04e914c14758628908b07439165861055615",
  lazy = false,
  config = function()
    local ts = require("nvim-treesitter")
    ts.install({
      "lua",
      "markdown",
      "markdown_inline",
      "python",
      "rust",
    }, {
      max_jobs = 1,
    })
  end,
  build = ":TSUpdate",
}
