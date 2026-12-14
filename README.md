# 宏观经济学：中国视角 · V5.1

西藏大学 · 庞洪伟教授

## 最短发布步骤

1. 解压 macro-economics-china-v5.1.zip。打开解压后的目录，确认能直接看到 index.html、lab.html、data.csv 和 chapters 文件夹。不要上传压缩包本身。
2. 在 GitHub 新建公开仓库，建议命名 macro-economics-china。使用个人免费账户时选择 Public。若在已有仓库更新，先保留旧版提交或下载旧版备份，再使用原仓库名与原分支。
3. 在仓库 Code 页面使用 Add file → Upload files。空仓库也可以点击 uploading an existing file。一次拖入解压目录内的全部文件和 chapters 文件夹，保持原有层级，提交到 main。不要把外层文件夹一起拖入。仓库首页应直接显示 index.html。若浏览器漏传 .nojekyll，可用 Add file → Create new file 创建同名文件，内容可留一空行。
4. 进入 Settings → Pages。在 Build and deployment 中选 Deploy from a branch，选择 main 与 / (root)，保存。若使用其他分支，请选实际存放上述文件的分支。不需要配置自定义 Actions 或服务器。
5. 在 Actions 确认 Pages 部署完成，再从 Settings → Pages 的 Visit site 打开。项目站地址通常形如 https://用户名.github.io/macro-economics-china/ 。如仓库名不同，以 Pages 显示的地址为准。
6. 后续更新同样提交到发布分支。若页面未更新，先查看部署状态，再强制刷新。需要回退时可在版本控制中还原本次变更或重新提交旧版备份。

[GitHub Pages 官方发布源设置](https://docs.github.com/zh/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site)

## 上线验收

- 首页切换全国、城镇和农村。搜索“第11讲”，展开目录打开产出缺口，检查网址仍含仓库名。
- 第 11 讲第 4 个工具选择“低于自然失业率”。进入课后自测，答错后订正。查看研究任务下方的首次成绩和错题记录，刷新检查保存。
- 第 5 讲打开配套实验。分红实验默认首轮需求变化为 −10 万元，减少投资设为 0 后为 +30 万元。测试保留情景、恢复默认、下载建议和 CSV。
- 手机打开第 15 讲，通过本讲目录跳到高原案例，再回课程地图。若显示 404，检查 Pages 分支、根目录、大小写和章节文件层级。

## 文件与维护

- index.html 是首页和检索目录。chapters/lecture-01.html 到 lecture-15.html 是可直接编辑的独立讲次文件。lab.html 为实验室，data.csv 为 28 条原始数据，favicon.svg 为图标。.nojekyll 用于静态发布。
- 可直接双击 index.html 离线使用。为保证跨页进度一致，建议在该目录用 Python 3.10 以上运行 `python -m http.server 8000 --bind 127.0.0.1`，打开 http://127.0.0.1:8000/ 。网页运行不依赖 Python 或 Node.js。
- 修改章节标题或章节分区后运行 `python build_chapters.py` 刷新首页目录。若调整工具名，还需同步检查章节顶部的分层菜单、问题地图及首页标签。运行 `python verify.py` 检查文件、编号、目录、标签、站内引用，有 Node.js 时同时检查脚本语法。
- 更新统计数据时，同时更新 lab.html 中的 series、urls、totals、年份及比较文字和 data.csv。首页固定展示 2024 年案例，调整年份时需同步修改首页金额和比例。
- CSV 和实验室列出国家统计局原始出处。收支采用住户调查，公报采用各年发布时数值，后续修订不自动同步。原讲义历史数据及观点用于讨论，引用时应另核口径与版本。

## 课堂使用

每讲“课堂”列出三个核心工具，“自学”和“研究”展示拓展路径。全部原有工具均可通过本讲目录进入。投屏模式放大内容，全屏由浏览器控制，按 Esc 退出全屏。点击计时按钮可开始或中止五分钟讨论。

手动完成标记、最近学习位置、首次与最近自测结果、错题和研究笔记保存在当前浏览器，不上传服务器。课内原有反思、实验室的基准与政策备忘录需离开前下载。重置练习保留自测历史。公用电脑请先下载笔记，再清除本讲笔记与自测记录，必要时撤销手动完成标记并清除该站点的浏览器数据。禁用站点存储、切换设备、改变网址或本地文件协议可能影响记录。开放题按评分标准由师生评议。

本项目无账号、后台或成绩上报功能。请勿将含学生个人资料的笔记、成绩等上传至公开仓库。
