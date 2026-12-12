# 宏观经济学：中国视角

西藏大学 · 庞洪伟教授

## 发布到 GitHub Pages

1. 解压发布包。在 GitHub 仓库选择 Add file → Upload files，把解压后的文件和整个 chapters 文件夹拖入仓库根目录。保留原文件名和层级。根目录直接显示 index.html。请勿只上传 ZIP。
2. 提交到 main，打开 Settings → Pages → Build and deployment，选 Deploy from a branch、main、/ (root)，保存。使用其他分支时选择实际存放首页的分支。
3. 部署完成后按 Pages 显示的地址访问。以仓库名 macro-economics-china 为例，地址通常是 https://用户名.github.io/macro-economics-china/ 。
4. 上线验收时先刷新首页，再搜索“第11讲”，从工具目录打开产出缺口，检查链接保留仓库名。试一次抽题、下载摘要、返回课程地图。手机再打开第15讲验证末讲导航。

GitHub 只需托管静态文件，无需安装依赖或配置 Actions。核心为 index.html、favicon.svg 和 chapters 下的15个 HTML。包内含空文件 .nojekyll，如网页上传遗漏，可在仓库根目录新建同名空文件。没有以特殊字符开头的课程资源。

## 学习与教学

- 首页支持讲次、模块、关键词及工具标题检索。每讲保留讨论抽题、反思和教师指南。课后练习含情景模拟、两道自测、课堂追问与查证线索。
- 在课后练习中手动标记完成，再点可撤销。最近访问讲次及标记保存在当前浏览器本地。使用不同设备、禁用存储或清理浏览器数据会影响记录。无登录和服务器同步。
- 反思文字仅保留在当前页面，换页之前请下载摘要。浏览器禁用剪贴板时可手动复制。清空输入不会删除已经下载的文件。
- 双击 index.html 可以离线学习。建议保留完整目录。需要检验跨页进度时，在本目录运行 python -m http.server 8000 并访问 http://localhost:8000/ 。
- 历史课件中的估计、案例与讲者观点用于讨论。课后模拟为假定数据。公开引用前请核对原始来源、年份、口径及后续修订。首页收支数据来自国家统计局《2024年居民收入和消费支出情况》。

## 维护

chapters/lecture-01.html 至 lecture-15.html 是可直接编辑的完整课程源文件。修改章节标题或分区后运行 python build_chapters.py 刷新首页工具目录。此脚本不覆盖章节，不依赖原电脑路径。首页摘要和标签在 index.html 的 LECTURES 中维护。

本地使用 Python 3.10 及以上运行 python verify.py 检查文件、编号、链接、标签与索引。有 Node.js 时同时校验 JavaScript 语法。浏览器回归测试另见配套验收资料，网站运行不依赖这些脚本。
