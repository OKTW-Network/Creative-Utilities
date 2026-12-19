execute unless score #data.list.difference.recur_countdown cu-internal matches 1.. run return 0
data modify storage cu:io data.different.Input.1 set from storage cu:io data.list.difference.Input.1[0]
data modify storage cu:io data.different.Input.2 set from storage cu:io data.list.difference.Input.2[0]
function cu:data/different/main
execute if score #data.different.Result cu-io matches 0 if score #data.list.difference.result_identical cu-internal matches 1 run function cu:data/list/difference/_func/result_identical
execute if score #data.different.Result cu-io matches 1 if score #data.list.difference.result_different cu-internal matches 1 run function cu:data/list/difference/_func/result_different
data remove storage cu:io data.list.difference.Input.1[0]
data remove storage cu:io data.list.difference.Input.2[0]
execute if function cu:data/list/difference/_func/check_reach_count run return 1
scoreboard players remove #data.list.difference.recur_countdown cu-internal 1
scoreboard players add #data.list.difference.counter cu-internal 1
function cu:data/list/difference/_func/recur_compare
