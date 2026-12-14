* 05  增长核算与 TFP
* 问题  资本弹性如何影响残差？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  growth.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "growth.csv"
import delimited using "growth.csv", clear varnames(1) case(lower) asdouble
tsset year

* 与网页共用模拟投入。初始资本以投资增速 9% 估算。
local delta=.096
generate double k=inv/(.09+`delta') if _n==1
replace k=(1-`delta')*k[_n-1]+inv if _n>1
generate double ylog=ln(output)
generate double klog=ln(k)
generate double gy=100*D.ylog
foreach share in 40 50 60 70 {
    generate double cap`share'=`share'*D.klog
    generate double lab`share'=(100-`share')*labour_g
    generate double tfp`share'=gy-cap`share'-lab`share'
    summarize cap`share' lab`share' tfp`share' if year>=2008
}
quietly summarize tfp50 if year>=2008
if `delta'==.096 assert abs(r(mean)-1.83909438)<.0001
tsline tfp40 tfp50 tfp60, name(tfp61, replace)
graph export "results/tfp.png", replace

* 讨论  变更资本折旧率，说明为什么残差不能直接解释为创新。
display "PASS 05"
