#Abandoned, replaced with `version/compare`.
scoreboard players reset #version.compare.broadcast_relation.Result cu-io

data modify storage cu:io version.compare.Input.broadcast_speaker_name set from storage cu:io version.compare.broadcast_relation.Input.datapack_name
scoreboard players set #version.compare.Option.broadcast cu-io 1
scoreboard players operation #version.compare.Option.identical_suppress_broadcast cu-io = #version.compare.broadcast_relation.Option.suppress_identical cu-io
execute store success score #version.compare.broadcast_relation.Result cu-io run function cu:version/compare/main

function cu:version/compare/_reset_function
data remove storage cu:io version.compare.broadcast_relation.Input
scoreboard players reset #version.compare.broadcast_relation.Option.suppress_identical cu-io

return run execute unless score #version.compare.broadcast_relation.Result cu-io matches 0 run scoreboard players get #version.compare.broadcast_relation.Result cu-io
