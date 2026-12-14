* 12  供需冲击与长期识别
* 问题  沿一条曲线移动能否识别另一条曲线？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  shocks.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "shocks.csv"
import delimited using "shocks.csv", clear varnames(1) case(lower) asdouble

generate double supply_y=.5*supply_x
generate double demand_y=-.8*demand_x
twoway scatter supply_y supply_x || scatter demand_y demand_x, name(supply61, replace)
graph export "results/shocks.png", replace
* 延伸：用平稳模拟扰动构造二元系统，施加第 2 类冲击对第 1 个变量长期累计影响为零的限制
generate t=_n
tsset t
generate double growth=supply_x+.3*demand_x
generate double jobless=demand_x-.4*supply_x
matrix C=(.,0 \ .,.)
svar growth jobless, lags(1) lreq(C)

* 讨论  长期零限制是研究假设。网页散点图只演示几何关系。
display "PASS 12"
