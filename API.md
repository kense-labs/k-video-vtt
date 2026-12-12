# 网页字幕接口草案

建议导入名为 `video_vtt`。以下为讨论用伪签名，未承诺 K ABI。

```text
parse_web_cues(input, options) -> Result
vtt_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 媒体分片和时间基准，首个夹具使用「为网页字幕构造最小有效媒体分片和时间基准，调用 parse_web_cues。对照组覆盖固定帧率短片和非零起始时间」 |
| 成功 | 返回视频帧或时间事件，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。截断分片不得引起无限等待 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
