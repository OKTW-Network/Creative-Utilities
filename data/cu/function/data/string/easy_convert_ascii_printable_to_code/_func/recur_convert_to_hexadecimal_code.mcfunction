execute unless score #data.string.easy_convert_ascii_printable_to_code.recur_countdown cu-internal matches 1.. run return 0
data modify storage cu:internal dummy set value {character:''}
data modify storage cu:internal dummy.character set string storage cu:io data.string.easy_convert_ascii_printable_to_code.Input 0 1
data modify storage cu:io data.string.easy_convert_ascii_printable_to_code.Input set string storage cu:io data.string.easy_convert_ascii_printable_to_code.Input 1
execute store success score #1 cu-internal run function cu:data/string/lazy_convert_ascii_printable_character_to_hexadecimal_code with storage cu:internal dummy
execute if score #1 cu-internal matches 1 run data modify storage cu:internal data.string.easy_convert_ascii_printable_to_code.product_in_development append from storage cu:io data.string.lazy_convert_ascii_printable_character_to_hexadecimal_code.Result
execute if score #1 cu-internal matches 0 run scoreboard players add #data.string.easy_convert_ascii_printable_to_code.dropped_count cu-internal 1
execute if score #1 cu-internal matches 0 if score #data.string.easy_convert_ascii_printable_to_code.Option.must_not_drop cu-io matches 1.. if score #data.string.easy_convert_ascii_printable_to_code.dropped_count cu-internal = #data.string.easy_convert_ascii_printable_to_code.Option.must_not_drop cu-io run return run scoreboard players set #data.string.easy_convert_ascii_printable_to_code.develop_flag cu-internal 0
scoreboard players remove #data.string.easy_convert_ascii_printable_to_code.recur_countdown cu-internal 1
function cu:data/string/easy_convert_ascii_printable_to_code/_func/recur_convert_to_hexadecimal_code
