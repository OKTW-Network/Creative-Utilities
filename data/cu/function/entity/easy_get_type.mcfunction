scoreboard players set #entity.easy_get_type.FUNCTION_STAGE cu-io 0
data remove storage cu:io entity.easy_get_type.Result
execute unless entity @s run return fail

scoreboard players set #entity.easy_get_type.FUNCTION_STAGE cu-io 1
function cu:entity/easy_get_hyphenated_uuid
data modify storage cu:io data.string.resolve_text_component.Input set value {type:"selector",selector:""}
data modify storage cu:io data.string.resolve_text_component.Input.selector set from storage cu:io entity.easy_get_hyphenated_uuid.Result
function cu:data/string/resolve_text_component/main
data modify storage cu:io entity.easy_get_type.Result set from storage cu:io data.string.resolve_text_component.Result.hover_event.id

scoreboard players set #entity.easy_get_type.FUNCTION_STAGE cu-io -1
return run execute if data storage cu:io entity.easy_get_type.Result
