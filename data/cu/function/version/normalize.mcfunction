# Reminder
#  The first three elements of the list-format input will be converted to integers rather than being type-checked.
data remove storage cu:io version.normalize.Result
scoreboard players reset #version.normalize.Result.version_x cu-io
scoreboard players reset #version.normalize.Result.version_y cu-io
scoreboard players reset #version.normalize.Result.version_z cu-io
# Option.result_method
#  1 : Resulting in scoreboards and compound format.
#       {version_x:...,version_y:...,version_z:...,version_tag:"..."}
#  0 : Resulting in scoreboards and list format.
#       [(version_x),(version_y),(version_z),"(version_tag)"]
execute unless score #version.normalize.Option.result_method cu-io matches 0..1 run scoreboard players set #version.normalize.Option.result_method cu-io 0

function cu:version/_func/normalize_input
execute store result storage cu:io version.normalize.Result.version_x int 1 run scoreboard players operation #version.normalize.Result.version_x cu-io = #version.Input.version_x cu-io
execute store result storage cu:io version.normalize.Result.version_y int 1 run scoreboard players operation #version.normalize.Result.version_y cu-io = #version.Input.version_y cu-io
execute store result storage cu:io version.normalize.Result.version_z int 1 run scoreboard players operation #version.normalize.Result.version_z cu-io = #version.Input.version_z cu-io
data modify storage cu:io version.normalize.Result.version_tag set from storage cu:io version.Input.version_tag
execute if score #version.normalize.Option.result_method cu-io matches 1 if function cu:version/_func/produce_input_list_format run data modify storage cu:io version.normalize.Result set from storage cu:internal version.produce_input_list_format.Result

function cu:version/_reset_function
scoreboard players reset #version.normalize.Option.result_method cu-io

return run execute if data storage cu:io version.normalize.Result
