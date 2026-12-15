function cu:data/list/difference/_func/new_result
data modify storage cu:io data.list.difference.Result[-1].diff set value 0
data modify storage cu:io data.list.difference.Result[-1].value set from storage cu:io data.list.difference.Input.1[0]
