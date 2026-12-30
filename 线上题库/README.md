# 线上题库

[按学科打开全部文件](题库索引.md) · [机器学习说明](机器学习/README.md) · [编译原理说明](编译原理/README.md)

## 下载题库

| 用途 | 全科合集 | 解压后如何使用 |
|---|---|---|
| 阅读和打印 | [阅读版](阅读版合集/全部学科-阅读版.zip) | 默认含 PDF、Word 和 Markdown，保留章节、题号和出处 |
| 临时库测试 | [试导样本](刷刷题导入包/临时库试导.zip) | 每科选一种格式预览 6 题，核对选项、答案和下划线 |
| 正式导入 | [普通 Word](刷刷题导入包/正式导入-Word.zip) | 在刷刷题选择普通 Word 模式，每科上传一个文件 |
| 正式导入并保留章节与题号 | [Excel](刷刷题导入包/正式导入-Excel.zip) | 逐科上传客观题和参考题两份表 |

**正式 Word 与 Excel 二选一。** 试导题已包含在正式卷中。单科文件请从[题库索引](题库索引.md)下载，维护题目、来源与冲突时编辑各科的 `题库.xlsx`。只下载或阅读题库无需安装工具。

## 在资料仓库使用

资料和 [question-bank-toolkit](https://github.com/GetLearned/question-bank-toolkit) 是两个独立的 Git 仓库，默认放在同一个父目录下。首次使用时，若还没有工具仓库，在本资料仓库根目录运行以下命令。

```bash
git clone https://github.com/GetLearned/question-bank-toolkit.git ../question-bank-toolkit
```

VS Code 用户可以打开[题库维护工作区](../题库维护.code-workspace)，在一个窗口里查看两个目录。它只记录相对路径，不会下载工具或改变 Git 依赖。

首次使用和工具依赖改变时，运行 `bash 线上题库/scripts/setup.sh`。[安装脚本](scripts/setup.sh)按 [requirements.txt](requirements.txt) 在资料仓库的虚拟环境中以开发模式安装同级工具，后续修改 Python 源码即可生效。如果工具在其他目录，安装时将环境变量 `QBANK_TOOLKIT` 设为工具目录的绝对路径，并按需调整本地工作区路径。

在本仓库根目录运行以下命令。不传学科时，校验和导出脚本默认处理所有已登记学科。

```bash
bash 线上题库/scripts/check.sh
bash 线上题库/scripts/export.sh
bash 线上题库/scripts/export.sh 机器学习 --online
bash 线上题库/scripts/export.sh 编译原理 --reading
bash 线上题库/scripts/export.sh --all --no-pdf
bash 线上题库/scripts/qbank.sh status
```

每次导出都会在 `线上题库/<学科>/导出/打包/` 生成对应的单科 ZIP。执行 `bash 线上题库/scripts/export.sh` 且全部学科成功时，还会刷新全科合集。单科重导或部分失败时，保留上次的合集。仅导出某一版时，另一版保持原样。加 `--json` 可查看单科 `results[学科ID].archives` 和全科 `archives` 的本次实际路径。

导出默认包含中文 PDF，依赖 LibreOffice 与中文字体。可用 `SOFFICE` 环境变量指定转换程序。仅在线导入或使用 `--no-pdf` 时不需要 LibreOffice。跳过 PDF 会同时从新阅读包中排除历史 PDF。临时试跑加 `--out 试跑结果`，文件和 ZIP 都会写到独立目录。参数中的相对路径以命令所在目录为准。

## 通过 Agent 增加课程

[仓库指令](../AGENTS.md)与[项目技能](../.agents/skills/question-bank/SKILL.md)已经就绪。打开本仓库新会话后可以直接提出请求。

> $question-bank 扫描仓库，列出变化和未覆盖材料。逐科更新习题，保留已有人工答案，冲突单独列出，再生成阅读版和刷刷题导入版。

1. 运行 `bash 线上题库/scripts/qbank.sh scan` 预览识别结果。顶层按学科建目录，含同一份资料的多个路径按内容哈希标记。确认全部候选后加 `--register`，只想登记指定学科可编辑[注册表](../.qbank/config.yaml)。
2. 用 `bash 线上题库/scripts/qbank.sh extract 学科名` 提取带定位信息的原文。缓存和本地进度放在 .qbank 中。旧版 PPT、压缩包和图片需要另行核对。原文块由 Agent 结合原件整理成[有出处的记录](../.agents/skills/question-bank-extract/references/records.md)。
3. 用 `bash 线上题库/scripts/qbank.sh ingest 学科名 --input 题目.json` 首次建表。重复运行不会覆盖已有母表，按提示复核变更和候选表。修订后重新执行校验和导出。
4. 校验报告包含平台题型、题号对照和需复核项。状态和缓存仅用于本地恢复，不代表资料已人工核准或题目已同步至平台。

[本次扫描与验收](验收记录.md)
