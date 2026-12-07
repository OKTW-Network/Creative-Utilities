data modify storage cu:io version.Input set from storage cu:io version.compare.Input.1
scoreboard players operation #version.Input.version_x cu-io = #version.compare.Input.1.version_x cu-io
scoreboard players operation #version.Input.version_y cu-io = #version.compare.Input.1.version_y cu-io
scoreboard players operation #version.Input.version_z cu-io = #version.compare.Input.1.version_z cu-io
function cu:version/_func/normalize_input
scoreboard players operation #version.compare.Input.1.version_x cu-io = #version.Input.version_x cu-io
scoreboard players operation #version.compare.Input.1.version_y cu-io = #version.Input.version_y cu-io
scoreboard players operation #version.compare.Input.1.version_z cu-io = #version.Input.version_z cu-io
data modify storage cu:io version.compare.Input.1.version_tag set from storage cu:io version.Input.version_tag

data modify storage cu:io version.Input set from storage cu:io version.compare.Input.2
scoreboard players operation #version.Input.version_x cu-io = #version.compare.Input.2.version_x cu-io
scoreboard players operation #version.Input.version_y cu-io = #version.compare.Input.2.version_y cu-io
scoreboard players operation #version.Input.version_z cu-io = #version.compare.Input.2.version_z cu-io
function cu:version/_func/normalize_input
scoreboard players operation #version.compare.Input.2.version_x cu-io = #version.Input.version_x cu-io
scoreboard players operation #version.compare.Input.2.version_y cu-io = #version.Input.version_y cu-io
scoreboard players operation #version.compare.Input.2.version_z cu-io = #version.Input.version_z cu-io
data modify storage cu:io version.compare.Input.2.version_tag set from storage cu:io version.Input.version_tag
