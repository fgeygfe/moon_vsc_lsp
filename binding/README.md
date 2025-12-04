# vscode-languageserver-node MoonBit Binding

这是 vscode-languageserver-node 的 MoonBit FFI binding，允许在 MoonBit 中使用 Node.js 的语言服务器协议实现。

## 编译目标

**重要**: 此 binding 使用 `extern "js"`，因此需要编译到 JavaScript/Node.js 目标，而不是 wasm-gc。

编译时请使用：
```bash
moon build --target js
```

## 依赖

确保已安装 Node.js 和 vscode-languageserver-node：

```bash
npm install vscode-languageserver vscode-languageclient
```

## 使用示例

### 创建语言服务器

```moonbit
pub fn main() {
  let server = @lsp.create_server_stdio()
  
  // 设置处理器
  @lsp.on_initialize(server, fn(params) -> String {
    "{\"capabilities\":{\"textDocumentSync\":2,\"completionProvider\":{}}}"
  })
  
  @lsp.on_completion(server, fn(params) -> String {
    "{\"items\":[{\"label\":\"example\"}]}"
  })
  
  // 启动服务器
  @lsp.start(server)
}
```

## 注意事项

1. 此 binding 需要在 Node.js 环境中运行
2. JSON 参数和返回值都是字符串格式，需要手动序列化/反序列化
3. 某些高级功能可能需要额外的 FFI 绑定





