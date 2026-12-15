execute unless score #data.list.difference.excess_count cu-internal matches 1.. run return 0
function cu:data/list/difference/_func/new_result
data modify storage cu:io data.list.difference.Result[-1].diff set value 2
data modify storage cu:io data.list.difference.Result[-1].value set from storage cu:io data.list.difference.Input.1[0]
data remove storage cu:io data.list.difference.Input.1[0]
scoreboard players remove #data.list.difference.excess_count cu-internal 1
scoreboard players add #data.list.difference.counter cu-internal 1
execute if function cu:data/list/difference/_func/check_reach_count run return 1
function cu:data/list/difference/_func/recur_result_input_1_excess
