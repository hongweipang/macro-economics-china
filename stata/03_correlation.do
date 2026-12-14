* 03  相关性与共同趋势
* 问题  高相关能否说明存在因果关系？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  example.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "example.csv"
import delimited using "example.csv", clear varnames(1) case(lower) asdouble
generate t = _n
tsset t

correlate y x
assert abs(r(rho)-.98027876)<1e-6
generate double dy=D.y
generate double dx=D.x
pwcorr dy dx, sig
twoway scatter y x || lfit y x, name(corr61, replace)
graph export "results/correlation.png", replace

* 讨论  水平值和一阶差分的相关系数有何不同？
display "PASS 03"
