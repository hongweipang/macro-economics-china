* 13  金融摩擦与溢价
* 问题  杠杆率增加十个百分点时溢价如何变化？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  程序内设定的模拟参数。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
clear

set obs 61
generate leverage=29+_n
generate double premium=45*(leverage/30)^1.8
generate double increase=premium[_n+10]-premium
list if inlist(leverage,40,60,70)
twoway line premium leverage, ytitle("基点") name(premium61, replace)
graph export "results/premium.png", replace

* 讨论  凸性来自设定的函数，如何利用贷款样本检验？
display "PASS 13"
