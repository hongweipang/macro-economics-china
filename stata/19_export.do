* 19  导出回归表与图形
* 问题  如何保留精度与估计口径？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  example.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "example.csv"
import delimited using "example.csv", clear varnames(1) case(lower) asdouble
generate t = _n
tsset t

regress y x
putexcel set "results/estimates.xlsx", replace
putexcel A1=("参数") B1=("系数") C1=("标准误") D1=("样本量")
putexcel A2=("X") B2=(_b[x]) C2=(_se[x]) D2=(e(N))
twoway (scatter y x) (lfit y x), name(export61, replace)
graph export "results/fit.png", replace

* 讨论  报告时补充单位、频率、观测窗口及标准误类型。
display "PASS 19"
