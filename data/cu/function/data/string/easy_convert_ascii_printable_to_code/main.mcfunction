# Result
#  absent : No inputs can be converted or error.
#  [...]  : The result.
data remove storage cu:io data.string.easy_convert_ascii_printable_to_code.Result
data modify storage cu:internal dummy set value ''
data modify storage cu:internal dummy set string storage cu:io data.string.easy_convert_ascii_printable_to_code.Input
data modify storage cu:io data.string.easy_convert_ascii_printable_to_code.Input set from storage cu:internal dummy
# Option.hexadecimal
#  0   : Do not apply this option.
#  1.. : Resulting in hexadecimal values (string).
execute unless score #data.string.easy_convert_ascii_printable_to_code.Option.hexadecimal cu-io matches 0..1 run scoreboard players set #data.string.easy_convert_ascii_printable_to_code.Option.hexadecimal cu-io 0
# Option.must_not_drop
#  0   : Silently drop inputs that cannot be converted.
#  1.. : Specify the number of dropped inputs required to cause the function to fail.
execute unless score #data.string.easy_convert_ascii_printable_to_code.Option.must_not_drop cu-io matches 0.. run scoreboard players set #data.string.easy_convert_ascii_printable_to_code.Option.must_not_drop cu-io 0

data remove storage cu:internal data.string.easy_convert_ascii_printable_to_code.product_in_development
scoreboard players set #data.string.easy_convert_ascii_printable_to_code.develop_flag cu-internal 1
scoreboard players set #data.string.easy_convert_ascii_printable_to_code.dropped_count cu-internal 0
execute store result score #data.string.easy_convert_ascii_printable_to_code.recur_countdown cu-internal run data get storage cu:io data.string.easy_convert_ascii_printable_to_code.Input
execute if score #data.string.easy_convert_ascii_printable_to_code.Option.hexadecimal cu-io matches 0 run function cu:data/string/easy_convert_ascii_printable_to_code/_func/recur_convert_to_code
execute if score #data.string.easy_convert_ascii_printable_to_code.Option.hexadecimal cu-io matches 1 run function cu:data/string/easy_convert_ascii_printable_to_code/_func/recur_convert_to_hexadecimal_code
execute if score #data.string.easy_convert_ascii_printable_to_code.develop_flag cu-internal matches 1 run data modify storage cu:io data.string.easy_convert_ascii_printable_to_code.Result set from storage cu:internal data.string.easy_convert_ascii_printable_to_code.product_in_development

data remove storage cu:io data.string.easy_convert_ascii_printable_to_code.Input
scoreboard players reset #data.string.easy_convert_ascii_printable_to_code.Option.hexadecimal cu-io
scoreboard players reset #data.string.easy_convert_ascii_printable_to_code.Option.must_not_drop cu-io
data remove storage cu:internal data.string.easy_convert_ascii_printable_to_code

return run execute if data storage cu:io data.string.easy_convert_ascii_printable_to_code.Result
