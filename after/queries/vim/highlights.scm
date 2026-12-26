;; extends

; Identifiers
(au_event) @constant.builtin
((scope) @punctuation.delimiter
         (#offset-from! "end" @punctuation.delimiter 0 -1 0 0))

((set_value) @number (#lua-match? @number "^-?%d+$"))
((set_value) @string (#not-lua-match? @string "^-?%d+$"))

(range) @attribute

(command
  name: (command_name) @_normal
  arguments: (arguments) @string
  (#eq? @_normal "normal"))

; keywords
((augroup_name) @keyword (#lua-match? @keyword "[Ee][Nn][Dd]"))
(function_definition "abort" @keyword.modifier)

; punctuation
((au_option) @punctuation.special
             (#lua-match? @punctuation.special "^%+%+")
             (#offset-from! "start" @punctuation.special 0 0 0 2))

((option) @punctuation.special
        (#offset-from! "start" @punctuation.special 0 0 0 1))

((register) @punctuation.special
            (#offset-from! "start" @punctuation.special 0 0 0 1))
