# Tips

川农大计算机专业大四上复习资料

由于不使用lfs的情况下git单次提交不能超过100MB，对每个课程，主要是以下内容:

- 笔记：复习笔记
- 课件：课程课件
- 习题：网络或老师提供的习题


本仓库比较大，直接使用git clone可能报错，建议直接下载需要的文件或者使用[GitZip for github](https://microsoftedge.microsoft.com/addons/detail/gitzip-for-github/nlgkiabjnbdndgblhcaobimbpifcdkjj)插件。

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

[机器学习和编译原理题库](线上题库/题库索引.md) · [阅读和导入压缩包](线上题库/README.md#下载题库) · [维护、校验与导出说明](线上题库/README.md#在资料仓库使用)

本仓库使用 [GetLearned/question-bank-toolkit](https://github.com/GetLearned/question-bank-toolkit) 管理题库。工具从 Excel 母表检查重复题和答案冲突，分别导出阅读版与刷刷题导入版并打包。只需复习的同学可以直接下载上面的压缩包。
