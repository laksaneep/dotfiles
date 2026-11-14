return {
  "windwp/nvim-autopairs",
  event = { "InsertEnter" },
  config = function()
    require("nvim-autopairs").setup({
      check_ts = true, -- enable treesitter
      ts_config = {
        lua = { "string" }, -- don't add pairs in lua string treesitter nodes
        javascript = { "template_string" }, -- don't add pairs in javscript template_string treesitter nodes
        java = false, -- don't check treesitter on java
      },
    })
    -- blink.cmp adds brackets after accepting a function on its own,
    -- so no completion integration is needed here
  end,
}
