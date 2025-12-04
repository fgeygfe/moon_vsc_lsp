///|
/// Test Position creation and comparison
test "make_position" {
  let pos1 = make_position(0, 0)
  let pos2 = make_position(1, 5)
  let pos3 = make_position(10, 20)
  inspect(pos1, content="{line: 0, character: 0}")
  inspect(pos2, content="{line: 1, character: 5}")
  inspect(pos3, content="{line: 10, character: 20}")

  // Test equality
  let pos1_copy = make_position(0, 0)
  inspect(pos1 == pos1_copy, content="true")
  inspect(pos1 == pos2, content="false")
}

///|
/// Test Range creation
test "make_range" {
  let start = make_position(0, 0)
  let end = make_position(5, 10)
  let range = make_range(start, end)
  inspect(
    range,
    content="{start: {line: 0, character: 0}, end: {line: 5, character: 10}}",
  )

  // Test equality
  let range2 = make_range(make_position(0, 0), make_position(5, 10))
  inspect(range == range2, content="true")
}

///|
/// Test CompletionItemKind enum
test "completion_item_kind" {
  let kind1 = CompletionItemKind::Text
  let kind2 = CompletionItemKind::Function
  let kind3 = CompletionItemKind::Method
  inspect(kind1, content="Text")
  inspect(kind2, content="Function")
  inspect(kind3, content="Method")
  inspect(kind1 == CompletionItemKind::Text, content="true")
  inspect(kind1 == kind2, content="false")
}

///|
/// Test CompletionItem structure
test "completion_item" {
  let item1 = CompletionItem::{
    label: "test_function",
    kind: Some(CompletionItemKind::Function),
    detail: Some("A test function"),
    documentation: Some("This is a test function"),
    insert_text: Some("test_function()"),
  }
  inspect(item1.label, content="test_function")
  inspect(item1.kind, content="Some(Function)")
  let item2 = CompletionItem::{
    label: "simple",
    kind: None,
    detail: None,
    documentation: None,
    insert_text: None,
  }
  inspect(item2.label, content="simple")
  inspect(item2.kind, content="None")
}

///|
/// Test CompletionList
test "completion_list" {
  let items = [
    CompletionItem::{
      label: "item1",
      kind: Some(CompletionItemKind::Text),
      detail: None,
      documentation: None,
      insert_text: None,
    },
    CompletionItem::{
      label: "item2",
      kind: Some(CompletionItemKind::Function),
      detail: None,
      documentation: None,
      insert_text: None,
    },
  ]
  let list = CompletionList::{ is_incomplete: false, items }
  inspect(list.is_incomplete, content="false")
  inspect(list.items.length(), content="2")
  inspect(list.items[0].label, content="item1")
}

///|
/// Test Hover structure
test "hover" {
  let hover1 = Hover::{
    contents: "This is a hover message",
    range: Some(make_range(make_position(0, 0), make_position(0, 10))),
  }
  inspect(hover1.contents, content="This is a hover message")
  inspect(
    hover1.range,
    content="Some({start: {line: 0, character: 0}, end: {line: 0, character: 10}})",
  )
  let hover2 = Hover::{ contents: "Simple hover", range: None }
  inspect(hover2.range, content="None")
}

///|
/// Test DiagnosticSeverity enum
test "diagnostic_severity" {
  let error = DiagnosticSeverity::Error
  let warning = DiagnosticSeverity::Warning
  let info = DiagnosticSeverity::Information
  let hint = DiagnosticSeverity::Hint
  inspect(error, content="Error")
  inspect(warning, content="Warning")
  inspect(info, content="Information")
  inspect(hint, content="Hint")
}

///|
/// Test Diagnostic structure
test "diagnostic" {
  let range = make_range(make_position(1, 0), make_position(1, 10))
  let diag1 = Diagnostic::{
    range,
    severity: Some(DiagnosticSeverity::Error),
    code: Some("E001"),
    source: Some("moonbit"),
    message: "This is an error",
  }
  inspect(diag1.message, content="This is an error")
  inspect(diag1.severity, content="Some(Error)")
  inspect(diag1.code, content="Some(\"E001\")")
  let diag2 = Diagnostic::{
    range,
    severity: None,
    code: None,
    source: None,
    message: "Simple diagnostic",
  }
  inspect(diag2.severity, content="None")
}

///|
/// Test MessageType enum
test "message_type" {
  let error = MessageType::Error
  let warning = MessageType::Warning
  let info = MessageType::Info
  let log = MessageType::Log
  inspect(error, content="Error")
  inspect(warning, content="Warning")
  inspect(info, content="Info")
  inspect(log, content="Log")
}

///|
/// Test TextDocumentIdentifier
test "text_document_identifier" {
  let doc_id = TextDocumentIdentifier::{ uri: "file:///path/to/file.mbt" }
  inspect(doc_id.uri, content="file:///path/to/file.mbt")
  let doc_id2 = TextDocumentIdentifier::{ uri: "file:///path/to/file.mbt" }
  inspect(doc_id == doc_id2, content="true")
}

///|
/// Test VersionedTextDocumentIdentifier
test "versioned_text_document_identifier" {
  let doc_id = VersionedTextDocumentIdentifier::{
    uri: "file:///path/to/file.mbt",
    version: 1,
  }
  inspect(doc_id.uri, content="file:///path/to/file.mbt")
  inspect(doc_id.version, content="1")
  let doc_id2 = VersionedTextDocumentIdentifier::{
    uri: "file:///path/to/file.mbt",
    version: 2,
  }
  inspect(doc_id == doc_id2, content="false")
}

///|
/// Test TextDocumentItem
test "text_document_item" {
  let doc_item = TextDocumentItem::{
    uri: "file:///path/to/file.mbt",
    language_id: "moonbit",
    version: 1,
    text: "pub fn main() { }",
  }
  inspect(doc_item.uri, content="file:///path/to/file.mbt")
  inspect(doc_item.language_id, content="moonbit")
  inspect(doc_item.version, content="1")
  inspect(doc_item.text, content="pub fn main() { }")
}

///|
/// Test methods constants
test "methods_constants" {
  inspect(methods.initialize, content="initialize")
  inspect(methods.initialized, content="initialized")
  inspect(methods.shutdown, content="shutdown")
  inspect(methods.text_document_completion, content="textDocument/completion")
  inspect(methods.text_document_hover, content="textDocument/hover")
  inspect(methods.window_show_message, content="window/showMessage")
}
