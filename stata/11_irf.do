* 11  脉冲响应
* 问题  普通冲击与正交冲击的含义有何不同？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  example.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "example.csv"
import delimited using "example.csv", clear varnames(1) case(lower) asdouble
generate t = _n
tsset t

var y x, lags(1)
irf set "results/policy.irf", replace
irf create baseline, step(10) replace
irf table irf, impulse(y) response(y x)
irf graph irf, impulse(y) response(y x) name(irf61, replace)
graph export "results/irf.png", replace
irf table oirf, impulse(y) response(y x)

* 讨论  网页对应普通 IRF。正交化依赖排序，不能直接作政策归因。
display "PASS 11"
