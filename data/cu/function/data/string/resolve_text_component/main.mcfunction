data remove storage cu:io data.string.resolve_text_component.Result

execute summon minecraft:text_display run function cu:data/string/resolve_text_component/_func

data remove storage cu:io data.string.resolve_text_component.Input

return run execute if data storage cu:io data.string.resolve_text_component.Result
