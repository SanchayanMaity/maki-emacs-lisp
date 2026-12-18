return function(_U)
  -- The grammar parses defun/defsubst into one node and defmacro into
  -- another, and both carry the name and the parameter list as fields, so
  -- each line can show them.
  local FUNCTION = [[(function_definition
    name: (_) @name
    parameters: (_)? @context) @definition.function]]

  local MACRO = [[(macro_definition
    name: (_) @name
    parameters: (_)? @context) @definition.macro]]

  -- defvar and defconst have no node of their own; they parse as special
  -- forms, and the variable is the symbol right after the keyword.
  local CONSTANT = [[(special_form
    ["defvar" "defconst"]
    . (symbol) @name) @definition.constant]]

  -- defcustom and defface are plain lists, so a predicate picks them out by
  -- their head symbol. The head only feeds the predicate and stays off the
  -- line; the symbol after it is the name.
  local DEF_CUSTOM = [[((list (symbol) @head . (symbol) @name) @definition.constant
    (#match? @head "^defcustom$"))]]

  local DEF_FACE = [[((list (symbol) @head . (symbol) @name) @definition.type
    (#match? @head "^defface$"))]]

  return {
    version = 1,
    parser = "elisp",
    import_separator = ":",
    query = table.concat({
      FUNCTION,
      MACRO,
      CONSTANT,
      DEF_CUSTOM,
      DEF_FACE,
    }, "\n"),
  }
end