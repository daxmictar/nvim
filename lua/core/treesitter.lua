local ts = vim.treesitter
local api = vim.api

local langs = {
  "c",
  "css",
  "cuda",
  'cmake',
  'cpp',
  "dockerfile",
  "ebnf",
  "fennel",
  "git_config",
  "gitignore",
  'go',
  "gomod",
  "gosum",
  "gowork",
  "haskell",
  'bash',
  'javascript',
  'markdown',
  'nix',
  'nu',
  'python',
  'rust',
  'typescript',
  'zig',
}

for _, lang in ipairs(langs) do
  ::continue::
  local parser = lang
  ts.language.add(parser)

  if not parser then
    vim.print(string.format("Could not load parser: %s", lang))
    goto continue
  end

  api.nvim_create_autocmd("FileType", {
    pattern = parser,
    callback = function(event)
      ts.start(event.buf, lang)
    end
  })
end
