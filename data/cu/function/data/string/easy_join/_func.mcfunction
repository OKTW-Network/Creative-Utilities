data modify storage cu:internal dummy set value {string1:'',string2:'',string3:''}
data modify storage cu:internal dummy.string1 set from storage cu:internal data.string.easy_join.product_in_development
execute if data storage cu:internal data.string.easy_join.product_in_development run data modify storage cu:internal dummy.string2 set from storage cu:io data.string.easy_join.Option.separator
data modify storage cu:internal dummy.string3 set from storage cu:io data.string.easy_join.Input[0]
data remove storage cu:io data.string.easy_join.Input[0]
execute store success score #1 cu-internal run function cu:data/string/lazy_join3 with storage cu:internal dummy
execute if score #1 cu-internal matches 1 run data modify storage cu:internal data.string.easy_join.product_in_development set from storage cu:io data.string.lazy_join3.Result
execute if score #1 cu-internal matches 0 run scoreboard players add #data.string.easy_join.dropped_count cu-internal 1
execute if score #1 cu-internal matches 0 if score #data.string.easy_join.Option.must_not_drop cu-io matches 1.. if score #data.string.easy_join.dropped_count cu-internal = #data.string.easy_join.Option.must_not_drop cu-io run return run scoreboard players set #data.string.easy_join.develop_flag cu-internal 0
execute if data storage cu:io data.string.easy_join.Input[0] run function cu:data/string/easy_join/_func
