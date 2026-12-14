* 15  双重差分
* 问题  剔除对照组的同期变化后还剩多少？
* 在独立的 Stata 会话中运行。先保存内存数据，并将当前目录切换到解压后的 stata 文件夹。
* 输入  did.csv。所有示例均为教学模拟。
version 17.0
set more off
capture mkdir "results"
confirm file "did.csv"
import delimited using "did.csv", clear varnames(1) case(lower) asdouble

regress y i.treated##i.post
display _b[1.treated#1.post]
assert abs(_b[1.treated#1.post]-5)<1e-8
* 四格各一条，无剩余自由度。再用独立的模拟面板练习推断。
import delimited "panel.csv", clear varnames(1) case(lower) asdouble
generate policy=treated*post
didregress (y x) (policy), group(county) time(year)

* 讨论  点估计与因果识别是两个问题。
display "PASS 15"
