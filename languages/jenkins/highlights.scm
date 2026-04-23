; Comments
(line_comment) @comment
(block_comment) @comment

; ==================== Keywords ====================

; Top-level directive
"pipeline" @keyword

; Pipeline sections
"agent" @keyword
"parameters" @keyword
"environment" @keyword
"stages" @keyword
"stage" @keyword
"steps" @keyword
"post" @keyword
"when" @keyword
"options" @keyword
"triggers" @keyword
"tools" @keyword
"input" @keyword

; Agent options
"any" @keyword
"none" @keyword
"label" @keyword
"docker" @keyword
"dockerfile" @keyword

; Control flow
"script" @keyword
"parallel" @keyword
"matrix" @keyword

; ==================== Built-in Steps ====================
; Match identifiers in function_call nodes (sh, bat, echo, etc.)

(function_call
  (identifier) @function.builtin)

(function_call_with_closure
  (identifier) @function.builtin)

; ==================== Post Conditions ====================
; These are identifiers that appear as the first child in post blocks
; They get matched as keywords inside post_section context

(post_section
  (block
    (statement
      (function_call
        (identifier) @keyword))))

; ==================== Strings ====================

(string) @string
(interpolated_string) @string
(interpolation) @embedded
(variable_reference) @variable

; ==================== Literals ====================

(number) @number
(boolean) @boolean
"true" @boolean
"false" @boolean

; ==================== Identifiers ====================

; Named arguments (e.g., name: 'value')
(named_argument
  (identifier) @property)

; Stage names
(stage_declaration
  (string) @variable.parameter)

; Assignment targets (environment variables)
(assignment
  (identifier) @property)

; Map entries
(map_entry
  (identifier) @property)

; Property access chains
(property_access
  (identifier) @variable)

; Standalone identifiers (fallback)
(identifier) @variable

; ==================== Punctuation ====================

"{" @punctuation.bracket
"}" @punctuation.bracket
"(" @punctuation.bracket
")" @punctuation.bracket
"[" @punctuation.bracket
"]" @punctuation.bracket

"," @punctuation.delimiter
":" @punctuation.delimiter

; ==================== Operators ====================

"=" @operator
