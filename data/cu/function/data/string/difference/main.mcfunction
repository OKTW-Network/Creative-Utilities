# Reminder
#  Identical inputs are still compared one by one; running `cu:data/different/main` before may be reasonable.
#  The direction of the comparison is always from left to right.
#  RTL is untested.
scoreboard players set #data.string.difference.FUNCTION_STAGE cu-io 0
# Result
#  absent      : Invalid input, no matches, or error.
#  [{...},...] : The result.
#                 {index:0..}                           : The index position in the string.
#                 {diff:0..3}                           : The difference between these characters.
#                                                          0 : Identical.
#                                                          1 : Different.
#                                                          2 : Excess from "Input.1".
#                                                          3 : Excess from "Input.2".
#                 {character:[<character>,<character>]} : When {diff} is 1, an array contains characters from "Input.1" and "Input.2".
#                 {character:<character>}               : When {diff} is 0, 2, or 3, the character of "Input.1" or "Input.2".
data remove storage cu:io data.string.difference.Result
data modify storage cu:internal dummy set value ''
data modify storage cu:internal dummy set string storage cu:io data.string.difference.Input.1
data modify storage cu:io data.string.difference.Input.1 set from storage cu:internal dummy
data modify storage cu:internal dummy set value ''
data modify storage cu:internal dummy set string storage cu:io data.string.difference.Input.2
data modify storage cu:io data.string.difference.Input.2 set from storage cu:internal dummy
execute if data storage cu:io data.string.difference.Input{1:''} if data storage cu:io data.string.difference.Input{2:''} run return run function cu:data/string/difference/_return_fail
# Option.mode
#  0 : Compare through.
#  1 : Pick the identical.
#  2 : Pick the different and the excess.
execute unless score #data.string.difference.Option.mode cu-io matches 0..2 run scoreboard players set #data.string.difference.Option.mode cu-io 0
# Option.ignore_excess
#  0 : Do not apply this option.
#  1 : Ignore the excess in the comparison.
execute unless score #data.string.difference.Option.ignore_excess cu-io matches 0..1 run scoreboard players set #data.string.difference.Option.ignore_excess cu-io 0
# Option.count
#  0   : No limitation to the count.
#  1.. : Specify the maximum number of outputs.
execute unless score #data.string.difference.Option.count cu-io matches 0.. run scoreboard players set #data.string.difference.Option.count cu-io 0

scoreboard players set #data.string.difference.FUNCTION_STAGE cu-io 1
scoreboard players set #data.string.difference.counter cu-internal 0
scoreboard players set #data.string.difference.result_identical cu-internal 0
scoreboard players set #data.string.difference.result_different cu-internal 0
execute if score #data.string.difference.Option.mode cu-io matches 0..1 run scoreboard players set #data.string.difference.result_identical cu-internal 1
execute if score #data.string.difference.Option.mode cu-io matches 0..2 unless score #data.string.difference.Option.mode cu-io matches 1 run scoreboard players set #data.string.difference.result_different cu-internal 1
scoreboard players set #data.string.difference.result_count cu-internal 0

scoreboard players set #data.string.difference.FUNCTION_STAGE cu-io 2
execute store result score #1 cu-internal run data get storage cu:io data.string.difference.Input.1
execute store result score #2 cu-internal run data get storage cu:io data.string.difference.Input.2
scoreboard players set #data.string.difference.excess_count cu-internal 1
execute if score #1 cu-internal < #2 cu-internal run scoreboard players set #data.string.difference.excess_count cu-internal -1
execute if score #1 cu-internal < #2 cu-internal run scoreboard players operation #1 cu-internal >< #2 cu-internal
scoreboard players operation #data.string.difference.recur_countdown cu-internal = #2 cu-internal
scoreboard players operation #1 cu-internal -= #2 cu-internal
scoreboard players operation #data.string.difference.excess_count cu-internal *= #1 cu-internal
function cu:data/string/difference/_func/recur_compare
execute if score #data.string.difference.recur_countdown cu-internal matches 1.. run return run function cu:data/string/difference/_return_result

scoreboard players set #data.string.difference.FUNCTION_STAGE cu-io 3
execute if score #data.string.difference.excess_count cu-internal matches 0 run return run function cu:data/string/difference/_return_result
execute if score #data.string.difference.Option.ignore_excess cu-io matches 1 run return run function cu:data/string/difference/_return_result
execute if score #data.string.difference.result_different cu-internal matches 0 run return run function cu:data/string/difference/_return_result
function cu:data/string/difference/_func/recur_result_input_1_excess
function cu:data/string/difference/_func/recur_result_input_2_excess

scoreboard players set #data.string.difference.FUNCTION_STAGE cu-io -1
return run function cu:data/string/difference/_return_result
