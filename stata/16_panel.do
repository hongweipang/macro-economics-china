* 16  县域面板与固定效应
* 问题  如何控制不随时间变化的县域差异？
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

xtdescribe
xtreg y policy x i.year, fe vce(cluster county)
assert e(N)==400

* 讨论  县和年份固定效应能排除哪些遗漏变量？
display "PASS 16"
