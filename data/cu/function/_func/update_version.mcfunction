data modify storage cu:io version.Input set value [4,3,0,20]
scoreboard players set #version.normalize.Option.result_method cu-io 1
function cu:version/normalize
scoreboard players operation #previous_version_x cu-meta = #current_version_x cu-meta
scoreboard players operation #previous_version_y cu-meta = #current_version_y cu-meta
scoreboard players operation #previous_version_z cu-meta = #current_version_z cu-meta
data modify storage cu:meta previous_version_tag set from storage cu:meta current_version_tag
data modify storage cu:meta previous_version set from storage cu:meta current_version
scoreboard players operation #current_version_x cu-meta = #version.normalize.Result.version_x cu-io
scoreboard players operation #current_version_y cu-meta = #version.normalize.Result.version_y cu-io
scoreboard players operation #current_version_z cu-meta = #version.normalize.Result.version_z cu-io
data modify storage cu:meta current_version_tag set from storage cu:io version.normalize.Result[3]
data modify storage cu:meta current_version set from storage cu:io version.normalize.Result

execute store result score #1 cu-internal run data get storage cu:storage world[{id:'cu:world_config'}].data[{namespace:'cu'}].record[{id:'broadcast_version_on_load'}].value[0]
scoreboard players set #version.compare.Option.broadcast cu-io 0
execute if score #1 cu-internal matches 1.. run scoreboard players set #version.compare.Option.broadcast cu-io 1
scoreboard players set #version.compare.Option.identical_suppress_broadcast cu-io 0
execute if score #1 cu-internal matches 2 run scoreboard players set #version.compare.Option.identical_suppress_broadcast cu-io 1
scoreboard players operation #version.compare.Input.1.version_x cu-io = #previous_version_x cu-meta
scoreboard players operation #version.compare.Input.1.version_y cu-io = #previous_version_y cu-meta
scoreboard players operation #version.compare.Input.1.version_z cu-io = #previous_version_z cu-meta
data modify storage cu:io version.compare.Input.1.version_tag set from storage cu:meta previous_version_tag
scoreboard players operation #version.compare.Input.2.version_x cu-io = #current_version_x cu-meta
scoreboard players operation #version.compare.Input.2.version_y cu-io = #current_version_y cu-meta
scoreboard players operation #version.compare.Input.2.version_z cu-io = #current_version_z cu-meta
data modify storage cu:io version.compare.Input.2.version_tag set from storage cu:meta current_version_tag
data modify storage cu:io version.compare.Input.broadcast_speaker_name set value "Creative Utilities"
function cu:version/compare/main
