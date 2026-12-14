* 06  索洛增长模型
* 问题  储蓄率怎样改变稳态资本？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  程序内设定的模拟参数。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
clear

set obs 81
generate t=_n-1
local alpha=.35
foreach s in 20 35 {
    generate double k`s'=1 if _n==1
    replace k`s'=(.94*k`s'[_n-1]+`s'/100*k`s'[_n-1]^`alpha')/1.01 if _n>1
    generate double c`s'=(1-`s'/100)*k`s'^`alpha'
    display "稳态资本 " (`s'/100/(.06+.01))^(1/(1-`alpha'))
}
twoway line c20 c35 t, name(solow61, replace)
graph export "results/solow.png", replace

* 讨论  折旧率 6%、人口增速 1%，无技术进步。区分短期消费损失和长期收益。
display "PASS 06"
