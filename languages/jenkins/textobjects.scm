; ==================== @around ====================

(pipeline_block) @around
(agent_section) @around
(parameters_section) @around
(environment_section) @around
(stages_section) @around
(stage_declaration) @around
(steps_block) @around
(post_section) @around
(when_section) @around
(options_section) @around
(triggers_section) @around
(tools_section) @around
(input_section) @around
(script_block) @around
(parallel_section) @around
(matrix_section) @around
(function_call_with_closure) @around
(assignment) @around

; ==================== @inside ====================

(pipeline_block
  (block) @inside)

(stage_declaration
  (block) @inside)

(steps_block
  (block) @inside)

(post_section
  (block) @inside)

(when_section
  (block) @inside)

(environment_section
  (block) @inside)

(parameters_section
  (block) @inside)

(options_section
  (block) @inside)

(tools_section
  (block) @inside)

(triggers_section
  (block) @inside)

(script_block
  (block) @inside)

(parallel_section
  (block) @inside)

(matrix_section
  (block) @inside)

(function_call_with_closure
  (block) @inside)
