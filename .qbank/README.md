# 题库维护

复习、打印或导入刷刷题请直接使用[题库下载页](../线上题库/README.md)。这里保存可编辑的原始题库和审核依据。仓库是公开的，请勿写入个人信息或平台凭据。

| 学科 | Excel 母表 | 导出配置 | 校验报告 | 维护说明 |
|---|---|---|---|---|
| 机器学习 | [题库.xlsx](subjects/机器学习/题库.xlsx) | [配置](subjects/机器学习/config.yaml) | [报告](subjects/机器学习/校验报告.md) | [题目与来源](subjects/机器学习/README.md) |
| 编译原理 | [题库.xlsx](subjects/编译原理/题库.xlsx) | [配置](subjects/编译原理/config.yaml) | [报告](subjects/编译原理/校验报告.md) | [题目与来源](subjects/编译原理/README.md) |

[注册表](config.yaml) 已设置 `layout: split`。编辑母表后重新导出，避免直接改写生成的 Word、PDF、Markdown、Excel 导入表或 ZIP。校验报告、发布记录和维护文档与母表放在一起，下载目录只提供成品和使用说明。

## 本地打包与远程下载

[注册表](config.yaml) 中的 `index_archives: false` 让题库索引只提供原件链接。单科 ZIP 和全科合集仍按原路径在本地生成，由 Git 忽略。请勿强制提交压缩包。更新题量时同步检查下载页中的 Excel 文件名。

## 使用独立工具

请使用同时支持[分离布局](https://github.com/GetLearned/question-bank-toolkit/blob/main/docs/workflow.md#分开维护文件和下载文件)和 [`index_archives`](https://github.com/GetLearned/question-bank-toolkit/blob/main/docs/workflow.md#压缩包只在本地保留) 的工具源码。早期 v0.1.0 安装包尚不支持这些配置。以下命令从复习资料仓库根目录执行。已有同级工具仓库时请跳过克隆，确保源码已更新。

```bash
git clone https://github.com/GetLearned/question-bank-toolkit.git ../question-bank-toolkit
bash ../question-bank-toolkit/scripts/setup.sh
source ../question-bank-toolkit/.venv/bin/activate
qbank subjects
```

使用 VS Code 可打开[题库维护工作区](../题库维护.code-workspace)，同时查看两个独立仓库。后续使用只需激活工具的虚拟环境。PDF 需要 LibreOffice Writer 和中文字体，必要时通过 `SOFFICE` 指定转换程序。

## 校验与导出

```bash
qbank validate --all
qbank export --all
qbank status
```

- 只更新某一科可用 `qbank export 机器学习 --online` 或 `qbank export 编译原理 --reading`。单科导出保留上一次全科合集。
- 临时验证可用 `qbank export --all --no-pdf --out .qbank/work/试跑`，生成的报告和文件都在临时目录内。
- 完整导出成功后，核对[题库索引](../线上题库/题库索引.md)、各科报告及本地压缩包。正式 Word 和正式 Excel 选择一种上传，试导样本只在临时库使用。工具不会自动上传。

## 新增课程

1. 在根目录按课程存放原始资料。运行 `qbank scan` 预览，确认候选后用 `qbank scan --register` 登记。也可只在[注册表](config.yaml)中添加指定课程。
2. 用 `qbank extract 学科名` 获取带位置的原文。按[记录规范](../.agents/skills/question-bank-extract/references/records.md)回看原件，核对题意、答案和来源。未决项先放入待复核。
3. 以 `qbank ingest 学科名 --input 题目.json` 建立母表。已有母表时，核对候选变更后再人工合并。查重、校验和导出通过后更新下载说明。

也可按[项目约定](../AGENTS.md)调用 [question-bank](../.agents/skills/question-bank/SKILL.md) 和 [question-bank-export](../.agents/skills/question-bank-export/SKILL.md)。

[本次验收记录](验收记录.md) · [机器学习发布对照](subjects/机器学习/发布记录/README.md) · [原始刷刷题模板](templates/shuashuati_模板.docx)
