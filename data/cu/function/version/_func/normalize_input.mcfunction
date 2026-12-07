data modify storage cu:internal dummy set value {version_x:0,version_y:0,version_z:0,version_tag:""}
execute if data storage cu:io version.Input[0] store result score #version.Input.version_x cu-io run data get storage cu:io version.Input[0]
execute if data storage cu:io version.Input.version_x store result score #version.Input.version_x cu-io run data get storage cu:io version.Input.version_x
execute unless score #version.Input.version_x cu-io matches 0..2147483647 run scoreboard players set #version.Input.version_x cu-io 0
execute store result storage cu:io version.Input.version_x int 1 run scoreboard players get #version.Input.version_x cu-io
execute if data storage cu:io version.Input[1] store result score #version.Input.version_y cu-io run data get storage cu:io version.Input[1]
execute if data storage cu:io version.Input.version_y store result score #version.Input.version_y cu-io run data get storage cu:io version.Input.version_y
execute unless score #version.Input.version_y cu-io matches 0..2147483647 run scoreboard players set #version.Input.version_y cu-io 0
execute store result storage cu:io version.Input.version_y int 1 run scoreboard players get #version.Input.version_y cu-io
execute if data storage cu:io version.Input[2] store result score #version.Input.version_z cu-io run data get storage cu:io version.Input[2]
execute if data storage cu:io version.Input.version_z store result score #version.Input.version_z cu-io run data get storage cu:io version.Input.version_z
execute unless score #version.Input.version_z cu-io matches 0..2147483647 run scoreboard players set #version.Input.version_z cu-io 0
execute store result storage cu:io version.Input.version_z int 1 run scoreboard players get #version.Input.version_z cu-io
data modify storage cu:internal dummy.version_tag set string storage cu:io version.Input[3]
data modify storage cu:internal dummy.version_tag set string storage cu:io version.Input.version_tag
data remove storage cu:io version.Input
data modify storage cu:io version.Input set from storage cu:internal dummy
