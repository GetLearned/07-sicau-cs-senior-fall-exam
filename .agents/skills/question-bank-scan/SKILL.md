---
name: question-bank-scan
description: 只读检查课程来源目录，识别学科、完全重复的文件、变更、缺失和不支持的格式。用户只要求扫描时不创建题库。
---

# 盘点资料

在资料仓库中运行 `qbank scan --json`。清单写到 .qbank/manifest.json，先读本次差异再进行下一次扫描。只盘点时不要登记或导出。

- 按 source 确认是课程目录，区分习题、课件、笔记、答案卷和空白卷。扫描只能识别相同字节，有答案和无答案版本仍须逐题对齐。
- 处理新学科且所有候选均正确时运行 `qbank scan --register`。若发现无关目录，只把确认的 name、source 写到 .qbank/config.yaml 的 subjects 映射，运行 `qbank subjects` 核对。
- 将 duplicate_of 对应路径保留在来源表。文件移除后核对历史来源，不直接删题。不要把导出目录、母表、缓存、隐藏目录当作习题。
- 空文件、压缩包、扫描图、旧版 Office、未成功解码的文件单列。不能从文件数推算题量。
