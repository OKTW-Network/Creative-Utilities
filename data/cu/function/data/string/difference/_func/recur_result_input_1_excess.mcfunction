execute unless score #data.string.difference.excess_count cu-internal matches 1.. run return 0
function cu:data/string/difference/_func/new_result
data modify storage cu:io data.string.difference.Result[-1].diff set value 2
data modify storage cu:io data.string.difference.Result[-1].character set string storage cu:io data.string.difference.Input.1 0 1
data modify storage cu:io data.string.difference.Input.1 set string storage cu:io data.string.difference.Input.1 1
scoreboard players remove #data.string.difference.excess_count cu-internal 1
scoreboard players add #data.string.difference.counter cu-internal 1
execute if function cu:data/string/difference/_func/check_reach_count run return 1
function cu:data/string/difference/_func/recur_result_input_1_excess
