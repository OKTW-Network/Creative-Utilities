execute if score #data.string.difference.Option.count cu-io matches 0 run return 0
execute if score #data.string.difference.result_count cu-internal = #data.string.difference.Option.count cu-io run return 1
return fail
