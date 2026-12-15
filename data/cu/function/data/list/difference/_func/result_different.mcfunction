function cu:data/list/difference/_func/new_result
data modify storage cu:io data.list.difference.Result[-1].diff set value 1
data modify storage cu:io data.list.difference.Result[-1].value append from storage cu:io data.list.difference.Input.1[0]
data modify storage cu:io data.list.difference.Result[-1].value append from storage cu:io data.list.difference.Input.2[0]
