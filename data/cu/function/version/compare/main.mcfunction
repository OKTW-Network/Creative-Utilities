# Reminder
#  The "tag" is not the same as a "pre-release version" from the SemVer; the comparison checks for existence rather than examining.
# Result
#  1 : Inputs identical.
#  2 : Input 1 is less than input 2.
#  3 : Input 2 is less than input 1.
#  4 : Same version number, but input 1 has a tag while input 2 doesn't.
#  5 : Same version number, but input 2 has a tag while input 1 doesn't.
#  6 : Same version number, both inputs have a tag but are different.
scoreboard players reset #version.compare.Result cu-io
function cu:version/compare/_func/normalize_input
# Option.broadcast
#  (Suppressed when "Input.broadcast_speaker_name" does not exist.)
#  0 : Do not apply this option.
#  1 : Broadcast the version number or relation between.
#       [("Input.broadcast_speaker_name")]: Version: (Version number or version numbers with a colored arrow between them indicate the relation.)
#        [Creative Utilities]: Version: 9.6.0-12
#        [Creative Utilities]: Version: 5.2.0-9 -> 5.88.99
execute unless score #version.compare.Option.broadcast cu-io matches 0..1 run scoreboard players set #version.compare.Option.broadcast cu-io 0
execute unless data storage cu:io version.compare.Input.broadcast_speaker_name run scoreboard players set #version.compare.Option.broadcast cu-io 0
# Option.identical_suppress_broadcast
#  0 : Do not apply this option.
#  1 : Suppress the broadcast if the inputs are identical.
execute unless score #version.compare.Option.identical_suppress_broadcast cu-io matches 0..1 run scoreboard players set #version.compare.Option.identical_suppress_broadcast cu-io 0

execute store result score #version.compare.Result cu-io run function cu:version/compare/_func/examine_input_relation
execute if score #version.compare.Option.broadcast cu-io matches 0 run return run function cu:version/compare/_return_result
execute if score #version.compare.Result cu-io matches 1 if score #version.compare.Option.identical_suppress_broadcast cu-io matches 1 run return run function cu:version/compare/_return_result
function cu:version/compare/_func/broadcast_input_relation

return run function cu:version/compare/_return_result
