local custom_clangd = "/mnt/local_ssd/spy/build/clangd"
local clangd_cmd = { "clangd", "--background-index" } -- Default system fallback

-- Check if the EC2-specific binary exists and is executable
if vim.fn.executable(custom_clangd) == 1 then
  clangd_cmd = { custom_clangd, "--background-index" }
end

return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      clangd = {
	mason = false,
        cmd = clangd_cmd,
      },
    },
  },
}
