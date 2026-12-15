# Reminder
#  Identical inputs are still compared one by one; running `cu:data/different/main` before may be reasonable.
#  The direction of the comparison is always from the list head ([0]) to the tail ([-1]).
scoreboard players set #data.list.difference.FUNCTION_STAGE cu-io 0
# Result
#  absent      : Invalid input or error.
#  [{...},...] : The result.
#                 {index:0..}               : The index of this item in the list.
#                 {diff:0..3}               : The difference in this item.
#                                              0 : Inputs identical.
#                                              1 : Inputs are different.
#                                              2 : Excess from "Input.1".
#                                              3 : Excess from "Input.2".
#                 {value:[<value>,<value>]} : When {diff} is 1, the values from "Input.1" and "Input.2".
#                 {value:<value>}           : When {diff} is 0, 2, or 3, the value of "Input.1" or "Input.2".
data remove storage cu:io data.list.difference.Result
execute unless data storage cu:io data.list.difference.Input.1[0] run data modify storage cu:io data.list.difference.Input.1 set value []
execute unless data storage cu:io data.list.difference.Input.2[0] run data modify storage cu:io data.list.difference.Input.2 set value []
execute if data storage cu:io data.list.difference.Input{1:[]} if data storage cu:io data.list.difference.Input{2:[]} run return run function cu:data/list/difference/_return_fail
# Option.mode
#  0 : Compare through.
#  1 : Pick the identical.
#  2 : Pick the different and the excess.
execute unless score #data.list.difference.Option.mode cu-io matches 0..2 run scoreboard players set #data.list.difference.Option.mode cu-io 0
# Option.ignore_excess
#  0 : Do not apply this option.
#  1 : Ignore the excess in the comparison.
execute unless score #data.list.difference.Option.ignore_excess cu-io matches 0..1 run scoreboard players set #data.list.difference.Option.ignore_excess cu-io 0
# Option.count
#  0   : No limitation to the count.
#  1.. : Specify the maximum number of outputs.
execute unless score #data.list.difference.Option.count cu-io matches 0.. run scoreboard players set #data.list.difference.Option.count cu-io 0

scoreboard players set #data.list.difference.FUNCTION_STAGE cu-io 1
scoreboard players set #data.list.difference.counter cu-internal 0
scoreboard players set #data.list.difference.result_identical cu-internal 0
scoreboard players set #data.list.difference.result_different cu-internal 0
execute if score #data.list.difference.Option.mode cu-io matches 0..1 run scoreboard players set #data.list.difference.result_identical cu-internal 1
execute if score #data.list.difference.Option.mode cu-io matches 0..2 unless score #data.list.difference.Option.mode cu-io matches 1 run scoreboard players set #data.list.difference.result_different cu-internal 1
scoreboard players set #data.list.difference.result_count cu-internal 0

scoreboard players set #data.list.difference.FUNCTION_STAGE cu-io 2
execute store result score #1 cu-internal run data get storage cu:io data.list.difference.Input.1
execute store result score #2 cu-internal run data get storage cu:io data.list.difference.Input.2
scoreboard players set #data.list.difference.excess_count cu-internal 0
execute if score #1 cu-internal > #2 cu-internal run scoreboard players set #data.list.difference.excess_count cu-internal 1
execute if score #1 cu-internal < #2 cu-internal run scoreboard players set #data.list.difference.excess_count cu-internal -1
execute if score #1 cu-internal < #2 cu-internal run scoreboard players operation #1 cu-internal >< #2 cu-internal
scoreboard players operation #data.list.difference.recur_countdown cu-internal = #2 cu-internal
scoreboard players operation #1 cu-internal -= #2 cu-internal
scoreboard players operation #data.list.difference.excess_count cu-internal *= #1 cu-internal
function cu:data/list/difference/_func/recur_compare

scoreboard players set #data.list.difference.FUNCTION_STAGE cu-io 3
execute if score #data.list.difference.excess_count cu-internal matches 0 run return run function cu:data/list/difference/_return_result
execute if score #data.list.difference.Option.ignore_excess cu-io matches 1 run return run function cu:data/list/difference/_return_result
execute if score #data.list.difference.result_different cu-internal matches 0 run return run function cu:data/list/difference/_return_result
execute if function cu:data/list/difference/_func/check_reach_count run return run function cu:data/list/difference/_return_result
function cu:data/list/difference/_func/recur_consume

scoreboard players set #data.list.difference.FUNCTION_STAGE cu-io 4
function cu:data/list/difference/_func/recur_result_input_1_excess
function cu:data/list/difference/_func/recur_result_input_2_excess

scoreboard players set #data.list.difference.FUNCTION_STAGE cu-io -1
return run function cu:data/list/difference/_return_result
