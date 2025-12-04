///| Simple LSP server example

///|

///| This example demonstrates how to create a basic language server using moon_vsc_lsp

///|

///|
/// Main function - create and start language server
fn main {
  let server = @lsp.create_server_stdio()

  // Set initialize handler
  // When client connects, server receives initialize request
  @lsp.on_initialize(server, fn(_params_json : String) -> String {
    // Return server capabilities configuration
    // textDocumentSync: 2 means incremental sync
    // completionProvider: {} means code completion is supported
    // hoverProvider: true means hover is supported
    "{\"capabilities\":{\"textDocumentSync\":2,\"completionProvider\":{},\"hoverProvider\":true}}"
  })

  // Set initialized handler
  // When initialization completes, server receives initialized notification
  @lsp.on_initialized(server, fn() -> Unit {
    @lsp.log_message_type(
      server,
      @lsp.MessageType::Log,
      "MoonBit LSP Server initialized",
    )
  })

  // Set document open handler
  // When client opens document, server receives didOpen notification
  @lsp.on_did_open(server, fn(params_json : String) -> Unit {
    @lsp.log_message_type(server, @lsp.MessageType::Log, "Document opened")
    // Can parse params_json and process document content here
  })

  // Set document change handler
  // When document content changes, server receives didChange notification
  @lsp.on_did_change(server, fn(params_json : String) -> Unit {
    // Can handle document changes here
  })

  // Set document close handler
  // When document closes, server receives didClose notification
  @lsp.on_did_close(server, fn(params_json : String) -> Unit {
    @lsp.log_message_type(server, @lsp.MessageType::Log, "Document closed")
  })

  // Set completion request handler
  // When user triggers code completion, server receives completion request
  @lsp.on_completion(server, fn(_params_json : String) -> String {
    // Return simple completion list
    // isIncomplete: false means this is a complete completion list
    // items: completion item array, each item contains label and kind
    "{\"isIncomplete\":false,\"items\":[{\"label\":\"example\",\"kind\":1},{\"label\":\"test\",\"kind\":2}]}"
  })

  // Set hover request handler
  // When user hovers over code, server receives hover request
  @lsp.on_hover(server, fn(_params_json : String) -> String {
    // Return hover information
    "{\"contents\":\"This is a hover tooltip. You can provide helpful information here.\"}"
  })

  // Set definition request handler
  // When user requests go to definition, server receives definition request
  @lsp.on_definition(server, fn(_params_json : String) -> String {
    // Return definition location (returning null here means not supported)
    "null"
  })

  // Start server
  // Server begins listening to stdio input/output
  @lsp.start(server)
}
