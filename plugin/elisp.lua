maki.api.set_slot("index.languages", function(prev, file)
  local specs, err = prev(file)
  specs = specs or { err }
  if file.ext == "el" or file.name == ".emacs" then
    local ok, add_err = maki.treesitter.language.add("elisp")
    table.insert(specs, ok and require("elisp.spec") or add_err)
  end
  return specs
end)