* 08  HP 滤波与产出缺口
* 问题  平滑参数是否影响缺口方向？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  growth.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "growth.csv"
import delimited using "growth.csv", clear varnames(1) case(lower) asdouble
tsset year

tsfilter hp gap=lny, smooth(100) trend(trend100)
tsfilter hp gap625=lny, smooth(6.25)
generate double pp=100*gap
generate double pp625=100*gap625
count if pp*pp625<0
tsline pp pp625, yline(0) name(hp61, replace)
graph export "results/gap.png", replace
* 实证工作台使用 Y 原值，进阶实验使用模拟对数产出
import delimited "example.csv", clear varnames(1) case(lower) asdouble
generate t=_n
tsset t
tsfilter hp cycle=y, smooth(6.25) trend(trend)
assert abs(trend[_N]-27.63916951)<1e-5

* 讨论  为什么统计趋势与潜在产出可能不一致？
display "PASS 08"
