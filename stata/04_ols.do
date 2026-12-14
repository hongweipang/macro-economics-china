* 04  线性回归与置信区间
* 问题  X 增加一个单位时，拟合值改变多少？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  example.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "example.csv"
import delimited using "example.csv", clear varnames(1) case(lower) asdouble
generate t = _n
tsset t

regress y x, level(95)
assert abs(_b[x]-.70596238)<1e-6
assert abs(_se[x]-.02098376)<1e-6
lincom x, level(95)
predict double residual, residuals
rvfplot, yline(0) name(ols61, replace)
graph export "results/residuals.png", replace
regress y x, vce(robust)

* 讨论  同方差和稳健标准误为何可能不同？
display "PASS 04"
