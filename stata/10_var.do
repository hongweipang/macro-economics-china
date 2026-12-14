* 10  二元 VAR 模型
* 问题  如何选择滞后阶数并检查稳定性？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  example.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "example.csv"
import delimited using "example.csv", clear varnames(1) case(lower) asdouble
generate t = _n
tsset t

varsoc y x, maxlag(4)
var y x, lags(1)
assert abs(_b[y:L.y]-.0791003)<1e-5
varstable
varlmar, mlag(2)

* 讨论  对照信息准则和残差检验，讨论短样本中过多参数的代价。
display "PASS 10"
