///| vscode-languageserver-node Client FFI Binding

///|
/// JavaScript Client object type
pub type JSClient

///|
/// JavaScript LanguageClientOptions object type
pub type JSLanguageClientOptions

///|
/// Create LanguageClient
extern "js" fn create_language_client_ffi(
  id : String,
  name : String,
  server_options : String,
  client_options : String,
) -> JSClient = "(id, name, serverOptions, clientOptions) => { const { LanguageClient } = require('vscode-languageclient/node'); const serverOpts = JSON.parse(serverOptions); const clientOpts = JSON.parse(clientOptions); return new LanguageClient(id, name, serverOpts, clientOpts); }"

///|
/// Start client
extern "js" fn start_client_ffi(client : JSClient) -> Unit = "(client) => { client.start(); }"

///|
/// Stop client
extern "js" fn stop_client_ffi(client : JSClient) -> Unit = "(client) => { client.stop(); }"

///|
/// Send request
extern "js" fn send_request_ffi(
  client : JSClient,
  method_name : String,
  params : String,
) -> String = "(client, methodName, params) => { return JSON.stringify(client.sendRequest(methodName, JSON.parse(params))); }"

///|
/// Send notification
extern "js" fn send_notification_ffi(
  client : JSClient,
  method_name : String,
  params : String,
) -> Unit = "(client, methodName, params) => { client.sendNotification(methodName, JSON.parse(params)); }"

///|
/// MoonBit Client wrapper structure
pub struct Client {
  js_client_val : JSClient
}

///|
/// Create client
pub fn create_client(
  id : String,
  name : String,
  server_options : String,
  client_options : String,
) -> Client {
  let js_client_val = create_language_client_ffi(
    id, name, server_options, client_options,
  )
  { js_client_val, }
}

///|
/// Start client
pub fn start_client(client : Client) -> Unit {
  start_client_ffi(client.js_client_val)
}

///|
/// Stop client
pub fn stop_client(client : Client) -> Unit {
  stop_client_ffi(client.js_client_val)
}

///|
/// Send request
pub fn send_request(
  client : Client,
  method_name : String,
  params : String,
) -> String {
  send_request_ffi(client.js_client_val, method_name, params)
}

///|
/// Send notification
pub fn send_notification(
  client : Client,
  method_name : String,
  params : String,
) -> Unit {
  send_notification_ffi(client.js_client_val, method_name, params)
}
