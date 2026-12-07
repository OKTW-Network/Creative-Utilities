data modify storage cu:internal version.produce_input_list_format.Result set value [0,0,0,'']
execute store result storage cu:internal version.produce_input_list_format.Result[0] int 1 run scoreboard players get #version.Input.version_x cu-io
execute store result storage cu:internal version.produce_input_list_format.Result[1] int 1 run scoreboard players get #version.Input.version_y cu-io
execute store result storage cu:internal version.produce_input_list_format.Result[2] int 1 run scoreboard players get #version.Input.version_z cu-io
data modify storage cu:internal version.produce_input_list_format.Result[3] set string storage cu:io version.Input.version_tag
return 1
