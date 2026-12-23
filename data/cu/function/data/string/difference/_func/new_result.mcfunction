data modify storage cu:io data.string.difference.Result append value {index:'INVALID',diff:'INVALID'}
execute store result storage cu:io data.string.difference.Result[-1].index int 1 run scoreboard players get #data.string.difference.counter cu-internal
scoreboard players add #data.string.difference.result_count cu-internal 1
