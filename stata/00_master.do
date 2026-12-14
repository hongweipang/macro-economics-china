* 运行前保存数据，在独立会话中 cd 到解压后的 stata 文件夹。
* 本程序依次读入教学数据，覆盖 results 下的同名教学输出。
version 17.0
set more off
capture confirm file "00_master.do"
if _rc {
    display as error "请先用 cd 命令切换到解压后的 stata 文件夹。"
    exit 601
}
do "01_import.do"
do "02_summary.do"
do "03_correlation.do"
do "04_ols.do"
do "05_growth.do"
do "06_solow.do"
do "07_ramsey.do"
do "08_hp.do"
do "09_adf.do"
do "10_var.do"
do "11_irf.do"
do "12_identification.do"
do "13_premium.do"
do "14_exchange.do"
do "15_did.do"
do "16_panel.do"
do "17_event.do"
do "18_robust.do"
do "19_export.do"
do "20_report.do"
display "ALL 20 PASSED"
