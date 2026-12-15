execute unless score #data.list.difference.recur_countdown cu-internal matches 1.. run return 0
data remove storage cu:io data.list.difference.Input.1[0]
data remove storage cu:io data.list.difference.Input.2[0]
scoreboard players remove #data.list.difference.recur_countdown cu-internal 1
scoreboard players add #data.list.difference.counter cu-internal 1
function cu:data/list/difference/_func/recur_consume
