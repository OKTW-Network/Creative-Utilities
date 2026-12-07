execute unless data storage cu:io version.Input[0] unless data storage cu:io version{Input:[]} run return fail
scoreboard players set #version.Input.version_x cu-io 0
execute store result score #version.Input.version_x cu-io run data get storage cu:io version.Input[0]
execute unless score #version.Input.version_x cu-io matches 0..2147483647 run scoreboard players set #version.Input.version_x cu-io 0
scoreboard players set #version.Input.version_y cu-io 0
execute store result score #version.Input.version_y cu-io run data get storage cu:io version.Input[1]
execute unless score #version.Input.version_y cu-io matches 0..2147483647 run scoreboard players set #version.Input.version_y cu-io 0
scoreboard players set #version.Input.version_z cu-io 0
execute store result score #version.Input.version_z cu-io run data get storage cu:io version.Input[2]
execute unless score #version.Input.version_z cu-io matches 0..2147483647 run scoreboard players set #version.Input.version_z cu-io 0
data modify storage cu:internal dummy set value ''
data modify storage cu:internal dummy set string storage cu:io version.Input[3]
data modify storage cu:io version.Input set value {}
data modify storage cu:io version.Input.version_tag set from storage cu:internal dummy
return 1
