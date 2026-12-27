data remove storage cu:internal version.produce_input_text_component.Result
data modify storage cu:io data.string.resolve_text_component.Input set value {translate:"%s.%s.%s-%s",with:[{type:"score",score:{name:"#version.Input.version_x",objective:"cu-io"}},{type:"score",score:{name:"#version.Input.version_y",objective:"cu-io"}},{type:"score",score:{name:"#version.Input.version_z",objective:"cu-io"}},{type:"nbt",source:"storage",nbt:"version.Input.version_tag",storage:"cu:io"}]}
execute if data storage cu:io version.Input{version_tag:''} run data modify storage cu:io data.string.resolve_text_component.Input.translate set value "%s.%s.%s"
function cu:data/string/resolve_text_component/main
return run data modify storage cu:internal version.produce_input_text_component.Result set from storage cu:io data.string.resolve_text_component.Result
