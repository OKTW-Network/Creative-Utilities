scoreboard players set #data.string.broadcast_text_component.FUNCTION_STAGE cu-io 0
# Result
#  none : Input absent, specific position in cu:simulation not loaded, or error.
#  0..1 : The successful.
scoreboard players reset #data.string.broadcast_text_component.Result cu-io
execute unless function cu:dimension/simulation/primary/check_loaded run return run function cu:data/string/broadcast_text_component/_return_fail
execute unless data storage cu:io data.string.broadcast_text_component.Input.speaker_name run return run function cu:data/string/broadcast_text_component/_return_fail
execute unless data storage cu:io data.string.broadcast_text_component.Input.message run return run function cu:data/string/broadcast_text_component/_return_fail

scoreboard players set #data.string.broadcast_text_component.FUNCTION_STAGE cu-io 1
execute in cu:simulation positioned 0 0 0 run summon minecraft:area_effect_cloud ~ ~ ~ {Tags:["cu-dummy.data.string.broadcast_text_component.speaker"],custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}},Radius:0.0f,WaitTime:0,Duration:0}
data modify storage cu:io data.string.resolve_text_component.Input set from storage cu:io data.string.broadcast_text_component.Input.speaker_name
execute unless function cu:data/string/resolve_text_component/main run return run function cu:data/string/broadcast_text_component/_return_fail
data modify entity @e[tag=cu-dummy.data.string.broadcast_text_component.speaker,limit=1] CustomName set from storage cu:io data.string.resolve_text_component.Result
data modify storage cu:io data.string.say_text_component.Input set from storage cu:io data.string.broadcast_text_component.Input.message
execute store success score #data.string.broadcast_text_component.Result cu-io as @e[tag=cu-dummy.data.string.broadcast_text_component.speaker,limit=1] run function cu:data/string/say_text_component/main
kill @e[tag=cu-dummy.data.string.broadcast_text_component.speaker]

scoreboard players set #data.string.broadcast_text_component.FUNCTION_STAGE cu-io -1
function cu:data/string/broadcast_text_component/_reset_function

return run execute unless score #data.string.broadcast_text_component.Result cu-io matches 0 run scoreboard players get #data.string.broadcast_text_component.Result cu-io
