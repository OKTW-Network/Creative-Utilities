data modify storage cu:internal version.compare.produce_input_relation_text_component.Result set value []
scoreboard players operation #version.Input.version_x cu-io = #version.compare.Input.1.version_x cu-io
scoreboard players operation #version.Input.version_y cu-io = #version.compare.Input.1.version_y cu-io
scoreboard players operation #version.Input.version_z cu-io = #version.compare.Input.1.version_z cu-io
data modify storage cu:io version.Input.version_tag set from storage cu:io version.compare.Input.1.version_tag
function cu:version/_func/produce_input_text_component
data modify storage cu:internal version.compare.produce_input_relation_text_component.Result append from storage cu:internal version.produce_input_text_component.Result
execute if score #version.compare.Result cu-io matches 1 run return 1
execute if score #version.compare.Result cu-io matches 2 run data modify storage cu:internal version.compare.produce_input_relation_text_component.Result append value {"text":" -> ","color":"green"}
execute if score #version.compare.Result cu-io matches 3 run data modify storage cu:internal version.compare.produce_input_relation_text_component.Result append value {"text":" -> ","color":"red"}
execute if score #version.compare.Result cu-io matches 4 run data modify storage cu:internal version.compare.produce_input_relation_text_component.Result append value {"text":" -> ","color":"aqua"}
execute if score #version.compare.Result cu-io matches 5 run data modify storage cu:internal version.compare.produce_input_relation_text_component.Result append value {"text":" -> ","color":"light_purple"}
execute if score #version.compare.Result cu-io matches 6 run data modify storage cu:internal version.compare.produce_input_relation_text_component.Result append value {"text":" -> ","color":"blue"}
scoreboard players operation #version.Input.version_x cu-io = #version.compare.Input.2.version_x cu-io
scoreboard players operation #version.Input.version_y cu-io = #version.compare.Input.2.version_y cu-io
scoreboard players operation #version.Input.version_z cu-io = #version.compare.Input.2.version_z cu-io
data modify storage cu:io version.Input.version_tag set from storage cu:io version.compare.Input.2.version_tag
function cu:version/_func/produce_input_text_component
data modify storage cu:internal version.compare.produce_input_relation_text_component.Result append from storage cu:internal version.produce_input_text_component.Result
return 2
