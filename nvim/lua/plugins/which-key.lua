require("which-key").setup({
  delay = 300,
  triggers = {
    { "<auto>", mode = "nixsotc" },
    { "g", mode = { "n" } },
  },
})
