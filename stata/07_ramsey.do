* 07  欧拉方程与跨期消费
* 问题  实际利率低于时间偏好率时会发生什么？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  程序内设定的模拟参数。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
clear

set obs 41
generate t=_n-1
* 给定利率下的近似增长率，初始消费标准化为 100
foreach r in 1 2 4 {
    generate double c`r'=100*(1+(`r'/100-.02)/2)^t
}
assert abs(c2-100)<1e-9
list if t==40
twoway line c1 c2 c4 t, name(ram61, replace)
graph export "results/consumption.png", replace

* 讨论  这里没有求解完整一般均衡。初始财富约束会如何改变消费水平？
display "PASS 07"
