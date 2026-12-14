* 01  导入与清洗
* 问题  样本是否具备可用的时间顺序？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  example.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "example.csv"
import delimited using "example.csv", clear varnames(1) case(lower) asdouble
generate t = _n
tsset t

describe
assert _N==48
isid period
assert !missing(x,y)
assert period==period[_n-1]+1 if _n>1
generate double lny=ln(y) if y>0
generate double mom=100*(y/L.y-1) if L.y!=0
* 若每行代表一个月，12 期即为一年
generate double yoy=100*(y/L12.y-1) if L12.y!=0
list in 1/14
save "results/clean.dta", replace

* 讨论  换成季度数据时，同比增长率要滞后几期？
display "PASS 01"
