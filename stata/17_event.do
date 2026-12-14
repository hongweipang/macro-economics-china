* 17  事件研究与平行趋势
* 问题  政策实施前的组间差距是否稳定？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  panel.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "panel.csv"
import delimited using "panel.csv", clear varnames(1) case(lower) asdouble
isid county year
xtset county year
generate byte policy = treated*post

* 基准年为 2018 年。2019 年同期实施，另有从未实施的对照组。
foreach yr of numlist 2014/2017 2019/2023 {
    generate event`yr'=treated*(year==`yr')
}
xtreg y event* x i.year, fe vce(cluster county)
testparm event2014-event2017
tempname out
tempfile path
postfile `out' int yr double b lo hi using `path'
forvalues yr=2014/2023 {
    if `yr'==2018 {
        post `out' (2018) (0) (0) (0)
    }
    else {
        quietly lincom event`yr'
        post `out' (`yr') (r(estimate)) (r(lb)) (r(ub))
    }
}
postclose `out'
use `path', clear
twoway (rcap lo hi yr) (connected b yr), xline(2018.5) yline(0) name(event61, replace)
graph export "results/event.png", replace

* 讨论  联合检验不显著不能证明平行趋势成立。
display "PASS 17"
