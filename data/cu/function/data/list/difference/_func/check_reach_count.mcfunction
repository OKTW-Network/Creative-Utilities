execute if score #data.list.difference.Option.count cu-io matches 0 run return 0
execute if score #data.list.difference.result_count cu-internal = #data.list.difference.Option.count cu-io run return 1
return fail
