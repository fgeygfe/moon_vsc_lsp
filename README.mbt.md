# moon_vsc_lsp

MoonBit bindings for vscode-languageserver-node, allowing you to write VSCode Language Server Protocol (LSP) plugins using MoonBit.

## Features

- **Full LSP Support**: Complete bindings for vscode-languageserver-node
- **Type Safety**: Strongly typed LSP protocol definitions
- **Easy to Use**: Simple API for creating language servers
- **JSON Handling**: Built-in JSON serialization/deserialization utilities

## Requirements

- MoonBit compiler
- Node.js (for running the language server)
- vscode-languageserver and vscode-languageclient packages

## Installation

Install the required Node.js packages:

```bash
npm install vscode-languageserver vscode-languageclient
```

## Quick Start

Create a simple language server:

```moonbit
pub fn main() {
  let server = @lsp.create_server_stdio()
  
  @lsp.on_initialize(server, fn(_) -> String {
    "{\"capabilities\":{\"textDocumentSync\":2,\"completionProvider\":{}}}"
  })
  
  @lsp.start(server)
}
```

## Building

**Important**: This binding uses `extern "js"`, so it must be compiled to JavaScript/Node.js target, not wasm-gc.

Build with:

```bash
moon build --target js
```

## Project Structure

- `binding/` - Core LSP bindings
  - `types.mbt` - LSP type definitions
  - `server.mbt` - Server-side bindings
  - `client.mbt` - Client-side bindings
- `main/` - Example implementations
  - `simple_server.mbt` - Basic language server example

## API Overview

### Server Creation

```moonbit
let server = @lsp.create_server_stdio()
```

### Setting Handlers

```moonbit
// Initialize handler
@lsp.on_initialize(server, fn(params_json : String) -> String {
  // Return server capabilities as JSON string
  "{\"capabilities\":{...}}"
})

// Document handlers
@lsp.on_did_open(server, fn(params_json : String) -> Unit {
  // Handle document open
})

@lsp.on_did_change(server, fn(params_json : String) -> Unit {
  // Handle document change
})

// Language feature handlers
@lsp.on_completion(server, fn(params_json : String) -> String {
  // Return completion list as JSON string
  "{\"items\":[...]}"
})

@lsp.on_hover(server, fn(params_json : String) -> String {
  // Return hover information as JSON string
  "{\"contents\":\"...\"}"
})
```

### Starting the Server

```moonbit
@lsp.start(server)
```

## Type Definitions

The `binding/types.mbt` module provides comprehensive LSP type definitions:

- `Position`, `Range` - Text positions and ranges
- `TextDocumentIdentifier` - Document identifiers
- `CompletionItem`, `CompletionList` - Code completion types
- `Hover` - Hover information
- `Diagnostic` - Error and warning diagnostics
- `MessageType` - Message severity levels
- And many more...

## Examples

See `main/simple_server.mbt` for a complete example of a language server with:
- Document synchronization
- Code completion
- Hover information
- Definition lookup

## Testing

Run tests with:

```bash
moon test --target js
```

Update test snapshots with:

```bash
moon test --update --target js
```

## Notes

1. This binding requires Node.js environment to run
2. JSON parameters and return values are string format, manual serialization/deserialization is needed
3. Some advanced features may require additional FFI bindings
4. The preferred target is `js` (configured in `moon.mod.json`)

## License

Apache-2.0
