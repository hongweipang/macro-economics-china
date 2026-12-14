* 09  ADF 单位根检验
* 问题  趋势序列适合直接回归吗？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  example.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "example.csv"
import delimited using "example.csv", clear varnames(1) case(lower) asdouble
generate t = _n
tsset t

dfuller y, lags(1) regress
assert abs(r(Zt)+.91113465)<1e-5
* 相同辅助回归；拒绝域应按 DF 分布判断
regress D.y L.y LD.y
display _b[L.y]/_se[L.y]
dfuller y, lags(1) trend

* 讨论  改变确定性趋势和滞后阶数时，应说明经济依据。
display "PASS 09"
