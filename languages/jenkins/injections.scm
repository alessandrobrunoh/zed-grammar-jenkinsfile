; Inject Groovy for script blocks
(script_block
  (block) @injection.content
  (#set! injection.language "groovy"))

; Inject bash for sh/bash step calls
(function_call
  (identifier) @_step
  (string) @injection.content
  (#match? @_step "^(sh|bash)$")
  (#set! injection.language "bash"))

; Inject batch for bat/cmd step calls
(function_call
  (identifier) @_step
  (string) @injection.content
  (#match? @_step "^(bat|cmd)$")
  (#set! injection.language "batch"))

; Inject PowerShell for powershell step calls
(function_call
  (identifier) @_step
  (string) @injection.content
  (#match? @_step "^(powershell|pwsh)$")
  (#set! injection.language "powershell"))
