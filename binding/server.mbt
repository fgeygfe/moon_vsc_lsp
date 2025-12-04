///| vscode-languageserver-node Server FFI Binding

///|
/// JavaScript Server object type (FFI type)
pub type JSServer

///|
/// JavaScript Connection object type
pub type JSConnection

///|
/// JavaScript InitializeParams object type
pub type JSInitializeParams

///|
/// JavaScript InitializeResult object type
pub type JSInitializeResult

///|
/// JavaScript ServerCapabilities object type
pub type JSServerCapabilities

///|
/// JavaScript TextDocumentSyncOptions object type
pub type JSTextDocumentSyncOptions

///|
/// Load vscode-languageserver module from Node.js
extern "js" fn require_lsp_server() -> JSServer = "() => require('vscode-languageserver')"

///|
/// Create Server instance (returns object containing connection)
extern "js" fn create_server_ffi(connection : JSConnection) -> JSServer = "(connection) => { return { connection: connection, capabilities: {} }; }"

///|
/// Create Connection instance (stdio)
extern "js" fn create_connection_stdio_ffi() -> JSConnection = "() => { const { createConnection, ProposedFeatures } = require('vscode-languageserver'); return createConnection(ProposedFeatures.all); }"

///|
/// Listen to server connection
extern "js" fn listen_server_ffi(server : JSServer) -> Unit = "(server) => { server.connection.listen(); }"

///|
/// 设置初始化处理器
extern "js" fn on_initialize_ffi(
  server : JSServer,
  handler : (JSInitializeParams) -> JSInitializeResult,
) -> Unit = "(server, handler) => { server.connection.onInitialize((params) => handler(params)); }"

///|
/// 设置初始化完成处理器
extern "js" fn on_initialized_ffi(
  server : JSServer,
  handler : () -> Unit,
) -> Unit = "(server, handler) => { server.connection.onInitialized(() => handler()); }"

///|
/// 设置文档打开处理器
extern "js" fn on_did_open_ffi(
  server : JSServer,
  handler : (String) -> Unit,
) -> Unit = "(server, handler) => { server.connection.onDidOpenTextDocument((params) => { handler(JSON.stringify(params)); }); }"

///|
/// 设置文档变更处理器
extern "js" fn on_did_change_ffi(
  server : JSServer,
  handler : (String) -> Unit,
) -> Unit = "(server, handler) => { server.connection.onDidChangeTextDocument((params) => { handler(JSON.stringify(params)); }); }"

///|
/// 设置文档关闭处理器
extern "js" fn on_did_close_ffi(
  server : JSServer,
  handler : (String) -> Unit,
) -> Unit = "(server, handler) => { server.connection.onDidCloseTextDocument((params) => { handler(JSON.stringify(params)); }); }"

///|
/// 设置完成请求处理器
extern "js" fn on_completion_ffi(
  server : JSServer,
  handler : (String) -> String,
) -> Unit = "(server, handler) => { server.connection.onCompletion((params) => { const result = JSON.parse(handler(JSON.stringify(params))); return result; }); }"

///|
/// 设置悬停请求处理器
extern "js" fn on_hover_ffi(
  server : JSServer,
  handler : (String) -> String,
) -> Unit = "(server, handler) => { server.connection.onHover((params) => { const result = JSON.parse(handler(JSON.stringify(params))); return result; }); }"

///|
/// 设置定义请求处理器
extern "js" fn on_definition_ffi(
  server : JSServer,
  handler : (String) -> String,
) -> Unit = "(server, handler) => { server.connection.onDefinition((params) => { const result = JSON.parse(handler(JSON.stringify(params))); return result; }); }"

///|
/// 设置引用请求处理器
extern "js" fn on_references_ffi(
  server : JSServer,
  handler : (String) -> String,
) -> Unit = "(server, handler) => { server.connection.onReferences((params) => { const result = JSON.parse(handler(JSON.stringify(params))); return result; }); }"

///|
/// 设置文档符号请求处理器
extern "js" fn on_document_symbol_ffi(
  server : JSServer,
  handler : (String) -> String,
) -> Unit = "(server, handler) => { server.connection.onDocumentSymbol((params) => { const result = JSON.parse(handler(JSON.stringify(params))); return result; }); }"

///|
/// 设置代码操作请求处理器
extern "js" fn on_code_action_ffi(
  server : JSServer,
  handler : (String) -> String,
) -> Unit = "(server, handler) => { server.connection.onCodeAction((params) => { const result = JSON.parse(handler(JSON.stringify(params))); return result; }); }"

///|
/// 设置重命名请求处理器
extern "js" fn on_rename_ffi(
  server : JSServer,
  handler : (String) -> String,
) -> Unit = "(server, handler) => { server.connection.onRenameRequest((params) => { const result = JSON.parse(handler(JSON.stringify(params))); return result; }); }"

///|
/// 发送诊断信息
extern "js" fn send_diagnostics_ffi(
  server : JSServer,
  uri : String,
  diagnostics : String,
) -> Unit = "(server, uri, diagnostics) => { server.connection.sendDiagnostics({ uri: uri, diagnostics: JSON.parse(diagnostics) }); }"

///|
/// 发送日志消息
extern "js" fn send_log_ffi(
  server : JSServer,
  message_type : Int,
  message : String,
) -> Unit = "(server, messageType, message) => { server.connection.sendNotification('window/logMessage', { type: messageType, message: message }); }"

///|
/// Send window message (window/showMessage)
extern "js" fn send_show_message_ffi(
  server : JSServer,
  message_type : Int,
  message : String,
) -> Unit = "(server, messageType, message) => { server.connection.sendNotification('window/showMessage', { type: messageType, message: message }); }"

///|
/// Create server capabilities object
extern "js" fn create_server_capabilities_ffi() -> JSServerCapabilities = "() => { const { ServerCapabilities, TextDocumentSyncKind } = require('vscode-languageserver'); return { textDocumentSync: TextDocumentSyncKind.Incremental, completionProvider: {}, hoverProvider: true }; }"

///|
/// Create initialize result
extern "js" fn create_initialize_result_ffi(
  capabilities : JSServerCapabilities,
) -> JSInitializeResult = "(capabilities) => { return { capabilities: capabilities }; }"

///|
/// MoonBit Server type alias
pub type Server = JSServer

///|
/// Create server (using stdio)
pub fn create_server_stdio() -> Server {
  let connection = create_connection_stdio_ffi()
  create_server_ffi(connection)
}

///|
/// Start server
pub fn start(server : Server) -> Unit {
  listen_server_ffi(server)
}

///|
/// Set initialize handler
pub fn on_initialize(server : Server, handler : (String) -> String) -> Unit {
  // Wrap handler to handle JSON conversion
  on_initialize_ffi(server, fn(
    _params : JSInitializeParams,
  ) -> JSInitializeResult {
    let _result_str = handler("") // Simplified implementation, should actually convert params
    create_initialize_result_ffi(create_server_capabilities_ffi())
  })
}

///|
/// Set initialized handler
pub fn on_initialized(server : Server, handler : () -> Unit) -> Unit {
  on_initialized_ffi(server, handler)
}

///|
/// Set document open handler
pub fn on_did_open(server : Server, handler : (String) -> Unit) -> Unit {
  on_did_open_ffi(server, handler)
}

///|
/// Set document change handler
pub fn on_did_change(server : Server, handler : (String) -> Unit) -> Unit {
  on_did_change_ffi(server, handler)
}

///|
/// Set document close handler
pub fn on_did_close(server : Server, handler : (String) -> Unit) -> Unit {
  on_did_close_ffi(server, handler)
}

///|
/// Set completion request handler
pub fn on_completion(server : Server, handler : (String) -> String) -> Unit {
  on_completion_ffi(server, handler)
}

///|
/// Set hover request handler
pub fn on_hover(server : Server, handler : (String) -> String) -> Unit {
  on_hover_ffi(server, handler)
}

///|
/// Set definition request handler
pub fn on_definition(server : Server, handler : (String) -> String) -> Unit {
  on_definition_ffi(server, handler)
}

///|
/// Set references request handler
pub fn on_references(server : Server, handler : (String) -> String) -> Unit {
  on_references_ffi(server, handler)
}

///|
/// Set document symbol request handler
pub fn on_document_symbol(
  server : Server,
  handler : (String) -> String,
) -> Unit {
  on_document_symbol_ffi(server, handler)
}

///|
/// Set code action request handler
pub fn on_code_action(server : Server, handler : (String) -> String) -> Unit {
  on_code_action_ffi(server, handler)
}

///|
/// Set rename request handler
pub fn on_rename(server : Server, handler : (String) -> String) -> Unit {
  on_rename_ffi(server, handler)
}

///|
/// Send diagnostics (using JSON string)
pub fn send_diagnostics(
  server : Server,
  uri : String,
  diagnostics : String,
) -> Unit {
  send_diagnostics_ffi(server, uri, diagnostics)
}

///|
/// Send diagnostics (using diagnostic array)
pub fn send_diagnostics_array(
  server : Server,
  uri : String,
  diagnostics : Array[Diagnostic],
) -> Unit {
  // Serialize diagnostic array to JSON
  let diag_str = serialize_diagnostics(diagnostics)
  send_diagnostics_ffi(server, uri, diag_str)
}

///|
/// Serialize diagnostic array to JSON string (using FFI)

///|
/// Accepts a JSON string containing diagnostic information and converts it to LSP protocol format
extern "js" fn serialize_diagnostics_ffi(diagnostics_json : String) -> String = "(diagnosticsJson) => { const diags = JSON.parse(diagnosticsJson); const result = diags.map(d => { const severityMap = { 'Error': 1, 'Warning': 2, 'Information': 3, 'Hint': 4 }; return { range: { start: { line: d.range.start.line, character: d.range.start.character }, end: { line: d.range.end.line, character: d.range.end.character } }, severity: d.severity ? severityMap[d.severity] : null, code: d.code || null, source: d.source || null, message: d.message }; }); return JSON.stringify(result); }"

///|
/// Convert Int to String (using FFI)
extern "js" fn int_to_string_ffi(n : Int) -> String = "(n) => String(n)"

///|
/// Serialize diagnostic array
fn serialize_diagnostics(diagnostics : Array[Diagnostic]) -> String {
  // Build diagnostic JSON array string
  let diag_json_items = diagnostics.map(fn(diag) {
    let severity_str = match diag.severity {
      Some(DiagnosticSeverity::Error) => "\"Error\""
      Some(DiagnosticSeverity::Warning) => "\"Warning\""
      Some(DiagnosticSeverity::Information) => "\"Information\""
      Some(DiagnosticSeverity::Hint) => "\"Hint\""
      None => "null"
    }
    let code_str = match diag.code {
      Some(code) => "\"" + code + "\""
      None => "null"
    }
    let source_str = match diag.source {
      Some(source) => "\"" + source + "\""
      None => "null"
    }
    let line_start = int_to_string_ffi(diag.range.start.line)
    let char_start = int_to_string_ffi(diag.range.start.character)
    let line_end = int_to_string_ffi(diag.range.end.line)
    let char_end = int_to_string_ffi(diag.range.end.character)
    "{\"range\":{\"start\":{\"line\":" +
    line_start +
    ",\"character\":" +
    char_start +
    "},\"end\":{\"line\":" +
    line_end +
    ",\"character\":" +
    char_end +
    "}},\"severity\":" +
    severity_str +
    ",\"code\":" +
    code_str +
    ",\"source\":" +
    source_str +
    ",\"message\":\"" +
    diag.message +
    "\"}"
  })
  let json_str = "[" + diag_json_items.join(",") + "]"
  serialize_diagnostics_ffi(json_str)
}

///|
/// 发送日志消息（使用 MessageType）
pub fn log_message_type(
  server : Server,
  message_type : MessageType,
  message : String,
) -> Unit {
  let msg_type_int = message_type_to_int(message_type)
  send_log_ffi(server, msg_type_int, message)
}

///|
/// 发送日志消息（使用整数类型）
pub fn log_message(
  server : Server,
  message_type : Int,
  message : String,
) -> Unit {
  send_log_ffi(server, message_type, message)
}

///|
/// 发送窗口消息（使用 MessageType）
pub fn show_message_type(
  server : Server,
  message_type : MessageType,
  message : String,
) -> Unit {
  let msg_type_int = message_type_to_int(message_type)
  send_show_message_ffi(server, msg_type_int, message)
}

///|
/// 发送窗口消息（使用整数类型）
pub fn show_message(
  server : Server,
  message_type : Int,
  message : String,
) -> Unit {
  send_show_message_ffi(server, message_type, message)
}
