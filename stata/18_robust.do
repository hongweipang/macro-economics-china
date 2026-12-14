* 18  稳健性与安慰剂
* 问题  结论对控制变量和假政策时点是否敏感？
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

xtreg y policy i.year, fe vce(cluster county)
estimates store simple61
xtreg y policy x i.year, fe vce(cluster county)
estimates store full61
estimates table simple61 full61, b(%9.4f) se(%9.4f)
generate placebo=treated*(year>=2017)
xtreg y placebo x i.year if year<2019, fe vce(cluster county)

* 讨论  解释政策前窗口较短对检验力的影响。
display "PASS 18"
