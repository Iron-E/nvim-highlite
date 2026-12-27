;; extends

; identifiers
(header_entity) @property
(method) @keyword
(raw_body) @markup.raw.block
((value) @number
         (#lua-match? @number "^%d+$"))
((value) @number.float
         (#lua-match? @number.float "^%d+(%.%d+)+$"))
