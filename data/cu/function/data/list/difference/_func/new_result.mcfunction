data modify storage cu:io data.list.difference.Result append value {index:'INVALID',diff:'INVALID'}
execute store result storage cu:io data.list.difference.Result[-1].index int 1 run scoreboard players get #data.list.difference.counter cu-internal
scoreboard players add #data.list.difference.result_count cu-internal 1
