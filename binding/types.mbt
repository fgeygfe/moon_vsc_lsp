///| LSP type definitions (for JSON serialization/deserialization)

///|
/// Position information
pub(all) struct Position {
  line : Int
  character : Int
} derive(Show, Eq, Compare)

///|
/// Text range
pub(all) struct Range {
  start : Position
  end : Position
} derive(Show, Eq)

///|
/// Document URI (typically a string-formatted URI in VSCode)
pub type URI = String

///|
/// Text document identifier
pub(all) struct TextDocumentIdentifier {
  uri : URI
} derive(Show, Eq)

///|
/// Versioned text document identifier
pub(all) struct VersionedTextDocumentIdentifier {
  uri : URI
  version : Int
} derive(Show, Eq)

///|
/// Text document item (used for didOpen)
pub(all) struct TextDocumentItem {
  uri : URI
  language_id : String
  version : Int
  text : String
} derive(Show, Eq)

///|
/// Completion item kind (CompletionItemKind)
pub(all) enum CompletionItemKind {
  Text
  Method
  Function
  Constructor
  Field
  Variable
  Class
  Interface
  Module
  Property
  Unit
  Value
  Enum
  Keyword
  Snippet
  Color
  File
  Reference
  Folder
  EnumMember
  Constant
  Struct
  Event
  Operator
  TypeParameter
} derive(Show, Eq)

///|
/// Completion item
pub(all) struct CompletionItem {
  label : String
  kind : CompletionItemKind?
  detail : String?
  documentation : String?
  insert_text : String?
} derive(Show, Eq)

///|
/// Completion list
pub(all) struct CompletionList {
  is_incomplete : Bool
  items : Array[CompletionItem]
} derive(Show, Eq)

///|
/// Hover information
pub(all) struct Hover {
  contents : String
  range : Range?
} derive(Show, Eq)

///|
/// Diagnostic severity
pub(all) enum DiagnosticSeverity {
  Error
  Warning
  Information
  Hint
} derive(Show, Eq)

///|
/// Diagnostic information
pub(all) struct Diagnostic {
  range : Range
  severity : DiagnosticSeverity?
  code : String?
  source : String?
  message : String
} derive(Show, Eq)

///|
/// 创建位置
pub fn make_position(line : Int, character : Int) -> Position {
  { line, character }
}

///|
/// Create a range
pub fn make_range(start : Position, end : Position) -> Range {
  { start, end }
}

///|
/// LSP message type (used by window/showMessage, etc.)
pub(all) enum MessageType {
  Error
  Warning
  Info
  Log
} derive(Show, Eq)

///|
/// Convert MessageType to integer type used in LSP protocol
pub fn message_type_to_int(msg_type : MessageType) -> Int {
  match msg_type {
    Error => 1
    Warning => 2
    Info => 3
    Log => 4
  }
}

///|
/// Position parameters (for request parameters)
pub struct TextDocumentPositionParams {
  text_document : TextDocumentIdentifier
  position : Position
} derive(Show, Eq)

///|
/// Create position parameters
pub fn make_text_document_position_params(
  text_document : TextDocumentIdentifier,
  position : Position,
) -> TextDocumentPositionParams {
  { text_document, position }
}

///|
/// Completion request parameters
pub struct CompletionParams {
  text_document : TextDocumentIdentifier
  position : Position
  context : CompletionContext?
} derive(Show, Eq)

///|
/// Completion context
pub struct CompletionContext {
  trigger_kind : Int
  trigger_character : String?
} derive(Show, Eq)

///|
/// Hover request parameters
pub type HoverParams = TextDocumentPositionParams

///|
/// Definition request parameters
pub type DefinitionParams = TextDocumentPositionParams

///|
/// Reference request parameters
pub struct ReferenceParams {
  text_document : TextDocumentIdentifier
  position : Position
  context : ReferenceContext
} derive(Show, Eq)

///|
/// Reference context
pub struct ReferenceContext {
  include_declaration : Bool
} derive(Show, Eq)

///|
/// Location (for definitions, references, etc.)
pub struct Location {
  uri : URI
  range : Range
} derive(Show, Eq)

///|
/// Create a location
pub fn make_location(uri : URI, range : Range) -> Location {
  { uri, range }
}

///|
/// Document symbol
pub struct DocumentSymbol {
  name : String
  detail : String?
  kind : SymbolKind
  deprecated : Bool?
  range : Range
  selection_range : Range
  children : Array[DocumentSymbol]?
} derive(Show, Eq)

///|
/// Symbol kind
pub enum SymbolKind {
  File
  Module
  Namespace
  Package
  Class
  Method
  Property
  Field
  Constructor
  Enum
  Interface
  Function
  Variable
  Constant
  String
  Number
  Boolean
  Array
  Object
  Key
  Null
  EnumMember
  Struct
  Event
  Operator
  TypeParameter
} derive(Show, Eq)

///|
/// Code action parameters
pub struct CodeActionParams {
  text_document : TextDocumentIdentifier
  range : Range
  context : CodeActionContext
} derive(Show, Eq)

///|
/// Code action context
pub struct CodeActionContext {
  diagnostics : Array[Diagnostic]
  only : Array[String]?
} derive(Show, Eq)

///|
/// Code action
pub struct CodeAction {
  title : String
  kind : String?
  diagnostics : Array[Diagnostic]?
  edit : WorkspaceEdit?
  command : Command?
} derive(Show, Eq)

///|
/// Workspace edit
pub struct WorkspaceEdit {
  changes : Array[(URI, Array[TextEdit])]?
  document_changes : Array[TextDocumentEdit]?
} derive(Show, Eq)

///|
/// Text edit
pub struct TextEdit {
  range : Range
  new_text : String
} derive(Show, Eq)

///|
/// Document edit
pub struct TextDocumentEdit {
  text_document : VersionedTextDocumentIdentifier
  edits : Array[TextEdit]
} derive(Show, Eq)

///|
/// Command
pub struct Command {
  title : String
  command : String
  arguments : Array[String]?
} derive(Show, Eq)

///|
/// Rename parameters
pub struct RenameParams {
  text_document : TextDocumentIdentifier
  position : Position
  new_name : String
} derive(Show, Eq)

///|
/// Initialize parameters
pub struct InitializeParams {
  process_id : Int?
  root_path : String?
  root_uri : URI?
  initialization_options : String?
  capabilities : ClientCapabilities?
  trace : String?
  workspace_folders : Array[WorkspaceFolder]?
} derive(Show, Eq)

///|
/// Client capabilities
pub struct ClientCapabilities {
  workspace : WorkspaceClientCapabilities?
  text_document : TextDocumentClientCapabilities?
} derive(Show, Eq)

///|
/// Workspace client capabilities
pub struct WorkspaceClientCapabilities {
  apply_edit : Bool?
  workspace_edit : Bool?
} derive(Show, Eq)

///|
/// Text document client capabilities
pub struct TextDocumentClientCapabilities {
  synchronization : Bool?
  completion : Bool?
  hover : Bool?
  signature_help : Bool?
  references : Bool?
  document_highlight : Bool?
  document_symbol : Bool?
  formatting : Bool?
  range_formatting : Bool?
  on_type_formatting : Bool?
  definition : Bool?
  code_action : Bool?
  code_lens : Bool?
  document_link : Bool?
  rename : Bool?
} derive(Show, Eq)

///|
/// Workspace folder
pub struct WorkspaceFolder {
  uri : URI
  name : String
} derive(Show, Eq)

///|
/// Server capabilities
pub struct ServerCapabilities {
  text_document_sync : Int?
  hover_provider : Bool?
  completion_provider : CompletionOptions?
  signature_help_provider : Bool?
  definition_provider : Bool?
  references_provider : Bool?
  document_highlight_provider : Bool?
  document_symbol_provider : Bool?
  workspace_symbol_provider : Bool?
  code_action_provider : Bool?
  code_lens_provider : Bool?
  document_formatting_provider : Bool?
  document_range_formatting_provider : Bool?
  document_on_type_formatting_provider : Bool?
  rename_provider : Bool?
  document_link_provider : Bool?
  color_provider : Bool?
  folding_range_provider : Bool?
  execute_command_provider : Bool?
} derive(Show, Eq)

///|
/// Completion options
pub struct CompletionOptions {
  resolve_provider : Bool?
  trigger_characters : Array[String]?
} derive(Show, Eq)

///|
/// Initialize result
pub struct InitializeResult {
  capabilities : ServerCapabilities
  server_info : ServerInfo?
} derive(Show, Eq)

///|
/// Server information
pub struct ServerInfo {
  name : String
  version : String?
} derive(Show, Eq)

///|
/// LSP standard method name constants (only common ones listed, can be extended as needed)
pub struct Methods {
  initialize : String
  initialized : String
  shutdown : String
  exit : String

  // Document synchronization
  text_document_did_open : String
  text_document_did_change : String
  text_document_did_close : String
  text_document_did_save : String

  // Language features
  text_document_completion : String
  completion_item_resolve : String
  text_document_hover : String
  text_document_definition : String
  text_document_references : String
  text_document_document_symbol : String
  text_document_code_action : String
  text_document_rename : String

  // Workspace
  workspace_symbol : String
  workspace_execute_command : String

  // Window
  window_show_message : String
  window_log_message : String
}

///|
/// Common LSP method names (other methods can be extended as needed)
pub let methods : Methods = {
  initialize: "initialize",
  initialized: "initialized",
  shutdown: "shutdown",
  exit: "exit",
  text_document_did_open: "textDocument/didOpen",
  text_document_did_change: "textDocument/didChange",
  text_document_did_close: "textDocument/didClose",
  text_document_did_save: "textDocument/didSave",
  text_document_completion: "textDocument/completion",
  completion_item_resolve: "completionItem/resolve",
  text_document_hover: "textDocument/hover",
  text_document_definition: "textDocument/definition",
  text_document_references: "textDocument/references",
  text_document_document_symbol: "textDocument/documentSymbol",
  text_document_code_action: "textDocument/codeAction",
  text_document_rename: "textDocument/rename",
  workspace_symbol: "workspace/symbol",
  workspace_execute_command: "workspace/executeCommand",
  window_show_message: "window/showMessage",
  window_log_message: "window/logMessage",
}
