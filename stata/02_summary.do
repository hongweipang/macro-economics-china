* 02  描述性统计
* 问题  均值能否代表典型观测？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  example.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "example.csv"
import delimited using "example.csv", clear varnames(1) case(lower) asdouble
generate t = _n
tsset t

summarize x y, detail
quietly summarize y
assert abs(r(mean)-19.25510896)<1e-5
histogram y, frequency title("Y 的样本分布") name(hist61, replace)
graph export "results/histogram.png", replace

* 讨论  比较中位数和均值，讨论异常值的作用。
display "PASS 02"
