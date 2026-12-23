execute unless score #data.string.difference.recur_countdown cu-internal matches 1.. run return 0
data modify storage cu:io data.different.Input.1 set string storage cu:io data.string.difference.Input.1 0 1
data modify storage cu:io data.different.Input.2 set string storage cu:io data.string.difference.Input.2 0 1
function cu:data/different/main
execute if score #data.different.Result cu-io matches 0 if score #data.string.difference.result_identical cu-internal matches 1 run function cu:data/string/difference/_func/result_identical
execute if score #data.different.Result cu-io matches 1 if score #data.string.difference.result_different cu-internal matches 1 run function cu:data/string/difference/_func/result_different
data modify storage cu:io data.string.difference.Input.1 set string storage cu:io data.string.difference.Input.1 1
data modify storage cu:io data.string.difference.Input.2 set string storage cu:io data.string.difference.Input.2 1
execute if function cu:data/string/difference/_func/check_reach_count run return 1
scoreboard players remove #data.string.difference.recur_countdown cu-internal 1
scoreboard players add #data.string.difference.counter cu-internal 1
function cu:data/string/difference/_func/recur_compare
