///| JSON 序列化/反序列化工具

///|

///| 提供类型安全的 JSON 处理功能，用于 LSP 协议通信

///|

///|
/// JSON 字符串类型
pub type JsonString = String

///|

///|
/// 将对象序列化为 JSON 字符串
extern "js" fn stringify_ffi(value : String) -> JsonString = "(value) => JSON.stringify(JSON.parse(value))"

///|

///|
/// 将 JSON 字符串反序列化为对象（返回 JSON 字符串表示）
extern "js" fn parse_ffi(json : JsonString) -> String = "(json) => JSON.stringify(JSON.parse(json))"

///|

///| 序列化对象为 JSON 字符串

///|
/// 注意：此函数接受一个已序列化的 JSON 字符串，然后重新序列化以确保格式正确
pub fn stringify(value : String) -> JsonString {
  stringify_ffi(value)
}

///|

///| 解析 JSON 字符串

///|
/// 返回序列化后的字符串表示，可用于进一步处理
pub fn parse(json : JsonString) -> String {
  parse_ffi(json)
}

///|

///| 将 MoonBit 结构体转换为 JSON 字符串的辅助函数

///|
/// 这是一个通用的序列化辅助函数，用于将结构体字段转换为 JSON
pub fn to_json_string(fields : Array[(String, String)]) -> JsonString {
  // 构建 JSON 对象字符串
  let pairs = fields.map(fn(pair) {
    let (key, value) = pair
    "\"" + key + "\":" + value
  })
  "{" + pairs.join(",") + "}"
}

///|

///| 从 JSON 字符串中提取字段值

///|
/// 这是一个简化的解析函数，实际使用中可能需要更复杂的解析逻辑
pub fn get_field(json : JsonString, field : String) -> String? {
  // 这是一个占位实现，实际应该使用更完善的 JSON 解析
  // 在 MoonBit 中，完整的 JSON 解析可能需要使用 FFI 调用 JavaScript 的 JSON.parse
  None
}
