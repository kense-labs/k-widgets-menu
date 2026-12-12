# 多级菜单接口草案

建议导入名为 `widgets_menu`。以下为讨论用伪签名，未承诺 K ABI。

```text
invoke_item(input, options) -> Result
menu_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 控件属性与用户事件，首个夹具使用「为多级菜单构造最小有效控件属性与用户事件，调用 invoke_item。对照组覆盖键盘操作与禁用状态下相同操作」 |
| 成功 | 返回控件状态和变更通知，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。禁用时不发出提交事件 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
