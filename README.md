# Jenkins Declarative Pipeline Support for Zed

This repository provides language support for Jenkins Declarative Pipeline within the Zed editor.

## Features

*   **Syntax Highlighting** for `.jenkins`, `Jenkinsfile`, and `jenkinsfile` files.
*   **Outline View** for pipeline and stage navigation.
*   **Text Objects** for code blocks (pipeline, stage, steps, etc.).
*   **Bracket Matching** for proper block navigation.

## Development

This project consists of two main parts:

*   `zed-grammar-jenkins`: Contains the Zed-specific extension configuration.
*   `tree-sitter-jenkins`: Contains the Tree-sitter grammar that parses Jenkins Declarative Pipeline code.

### Prerequisites

To modify the grammar, you must have the `tree-sitter` CLI installed:

```sh
npm install -g tree-sitter-cli
```

### Building and Testing

To build the grammar:
```sh
cd path/to/tree-sitter-jenkins
tree-sitter generate
```

To test changes locally in Zed:
1. Build the extension: `zed --dev build`
2. Reload Zed or press `Cmd+Shift+R` (macOS) / `Ctrl+Shift+R` (Linux/Windows)

## Supported Syntax

The grammar supports the following Jenkins Declarative Pipeline constructs:

### Directives
- `pipeline`, `agent`, `parameters`, `environment`, `stages`, `stage`, `steps`, `post`, `when`, `options`, `triggers`, `tools`, `input`
- Agent options: `any`, `none`, `label`, `docker`, `dockerfile`
- Control structures: `script`, `parallel`, `matrix`

### Built-in Steps
- Shell execution: `sh`, `bat`, `powershell`
- Build tools: `checkout`, `stash`, `unstash`
- Credentials: `withCredentials`, `sshagent`
- User interaction: `input`, `timeout`, `retry`
- Error handling: `catchError`
- Notifications: `mail` / `mailto`
- Workspace: `dir`, `ws`, `lock`, `node`

### Post Conditions
- `always`, `changed`, `fixed`, `regression`, `aborted`, `failure`, `success`, `unstable`, `cleanup`, `unsuccessful`

### Literals
- Strings (single and double quoted)
- Numbers
- Booleans: `true`, `false`
- Comments: `// ...` (line) and `/* ... */` (block)

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Author

Alessandro Bruno <alessandro.brunoh@gmail.com>