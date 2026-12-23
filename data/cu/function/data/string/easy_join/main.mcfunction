# Reminder
#  Macros can cause the SNBT escape sequence to apply twice or conflict with something.
#   (See function cu:data/string/lazy_convert_to_string for more information.)
scoreboard players set #data.string.easy_join.FUNCTION_STAGE cu-io 0
# Result
#  absent : Invalid input or error.
#  ""     : The result.
data remove storage cu:io data.string.easy_join.Result
execute unless data storage cu:io data.string.easy_join.Input[0] run return run function cu:data/string/easy_join/_return_fail
# Option.separator
#  absent or empty : Do not apply this option.
#  "..."           : Specify the separator. Must be a string or can become a string.
data modify storage cu:internal dummy set value ''
data modify storage cu:internal dummy set string storage cu:io data.string.easy_join.Option.separator
data modify storage cu:io data.string.easy_join.Option.separator set from storage cu:internal dummy
# Option.must_not_drop
#  0   : Silently drop invalid inputs.
#  1.. : Specify the number of dropped inputs required to cause the function to fail.
execute unless score #data.string.easy_join.Option.must_not_drop cu-io matches 0.. run scoreboard players set #data.string.easy_join.Option.must_not_drop cu-io 0

scoreboard players set #data.string.easy_join.FUNCTION_STAGE cu-io 1
data remove storage cu:internal data.string.easy_join.product_in_development
scoreboard players set #data.string.easy_join.develop_flag cu-internal 1
scoreboard players set #data.string.easy_join.dropped_count cu-internal 0
function cu:data/string/easy_join/_func
execute unless data storage cu:internal data.string.easy_join.product_in_development run scoreboard players set #data.string.easy_join.develop_flag cu-internal 0
execute if score #data.string.easy_join.develop_flag cu-internal matches 1 run data modify storage cu:io data.string.easy_join.Result set from storage cu:internal data.string.easy_join.product_in_development

scoreboard players set #data.string.easy_join.FUNCTION_STAGE cu-io -1
function cu:data/string/easy_join/_reset_function

return run execute if data storage cu:io data.string.easy_join.Result
