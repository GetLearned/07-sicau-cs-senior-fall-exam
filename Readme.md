# Tips

川农大计算机专业大四上复习资料

各科资料按目录存放，可以直接查看或下载单个文件。

- 笔记与复习总结
- 课程课件，含[编译原理各版课件和 PL/0 示例工程](01-编译原理/课件/README.md)
- 网络或老师提供的习题

希望这些文件能够帮助到你。

## 按目录下载（稀疏克隆）

如果只需要某门课的资料，可以用 Git 稀疏克隆按目录下载。下面以 `01-编译原理` 为例。

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/GetLearned/07-sicau-cs-senior-fall-exam.git
cd 07-sicau-cs-senior-fall-exam
git sparse-checkout set "01-编译原理"
```

把 `set` 后的路径换成需要的目录，路径从仓库根目录算起。一次选择多个目录时，给每个路径加上引号，并用空格隔开。要保留已选目录并追加其他目录，可以用 `git sparse-checkout add "另一个目录"`。

仓库根目录下的文件也会一同检出。如果选择嵌套目录，各级父目录下的直属文件也会检出。

## 线上题库

[机器学习和编译原理题库](线上题库/题库索引.md) · [阅读和导入文件](线上题库/README.md#下载题库) · [维护、校验与导出说明](.qbank/README.md)

两科共 735 题，可直接打开 Markdown 自测，或下载 PDF、Word 和 Excel。题库由 [GetLearned/question-bank-toolkit](https://github.com/GetLearned/question-bank-toolkit) 维护。
