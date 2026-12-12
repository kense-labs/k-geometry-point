# 空间点集操作接口草案

建议导入名为 `geometry_point`。以下为讨论用伪签名，未承诺 K ABI。

```text
transform_cloud(input, options) -> Result
point_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 几何元素与公差，首个夹具使用「为空间点集操作构造最小有效几何元素与公差，调用 transform_cloud。对照组覆盖单位立方体与共线点集合」 |
| 成功 | 返回形状或度量，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。退化输入明确标记无解 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
