* 14  生产率与实际汇率
* 问题  部门权重如何影响首年总体价格？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  程序内设定的模拟参数。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
clear

set obs 21
generate t=_n-1
generate double relative=100*1.03^t
foreach w in 30 70 {
    generate double price`w'=100-`w'+`w'/100*relative
}
assert abs(price70[2]-102.1)<1e-8
twoway line relative price30 price70 t, name(fx61, replace)
graph export "results/exchange.png", replace

* 讨论  固定基期篮子只加权一次，国外价格和名义汇率固定。
display "PASS 14"
