* 20  生成县域研究报告
* 问题  怎样把估计结果转化为有条件的政策判断？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  panel.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "panel.csv"
import delimited using "panel.csv", clear varnames(1) case(lower) asdouble
isid county year
xtset county year
generate byte policy = treated*post

xtreg y policy x i.year, fe vce(cluster county)
local b : display %7.3f _b[policy]
local se : display %7.3f _se[policy]
local n=e(N)
putdocx begin
putdocx paragraph, style(Title)
putdocx text ("县域冷链政策评估 · 模拟研究")
putdocx paragraph
putdocx text ("40 个模拟县，2014—2023 年，2019 年统一实施。结果变量为模拟收入指数。县与年份固定效应，标准误按县聚类。")
putdocx paragraph
putdocx text ("样本量 `n'，政策系数 `b'，标准误 `se'。")
putdocx paragraph
putdocx text ("解释需满足平行趋势、无差异性同期冲击和无溢出。模拟结果不能推广为真实政策效果。")
putdocx save "results/report.docx", replace

* 讨论  增加机制证据、反事实与异质性分析。
display "PASS 20"
