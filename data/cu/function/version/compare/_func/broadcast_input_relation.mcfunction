function cu:version/compare/_func/produce_input_relation_text_component
data modify storage cu:internal dummy set value ["Version: "]
data modify storage cu:internal dummy append from storage cu:internal version.compare.produce_input_relation_text_component.Result
execute if entity @a run return run tellraw @a ["",{translate:"[%s]: ",with:[{type:"nbt",source:"storage",storage:"cu:io",nbt:"version.compare.Input.broadcast_speaker_name",interpret:true}],color:"yellow",bold:true},{"type":"nbt","source":"storage","nbt":"dummy","storage":"cu:internal","interpret":true}]
data modify storage cu:io data.string.broadcast_text_component.Input.speaker_name set from storage cu:io version.compare.Input.broadcast_speaker_name
data modify storage cu:io data.string.broadcast_text_component.Input.message set from storage cu:internal dummy
function cu:data/string/broadcast_text_component/main
