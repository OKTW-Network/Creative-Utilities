function cu:data/string/difference/_func/new_result
data modify storage cu:io data.string.difference.Result[-1].diff set value 1
data modify storage cu:io data.string.difference.Result[-1].character append string storage cu:io data.string.difference.Input.1 0 1
data modify storage cu:io data.string.difference.Result[-1].character append string storage cu:io data.string.difference.Input.2 0 1
