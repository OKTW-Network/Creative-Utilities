#Abandoned, works the same as `version/produce_text_component`.
data remove storage cu:io version.raw_stringify.Result
function cu:version/_func/normalize_input

function cu:version/_func/produce_input_text_component
data modify storage cu:io version.raw_stringify.Result set from storage cu:internal version.produce_input_text_component.Result

function cu:version/_reset_function

return run execute if data storage cu:io version.raw_stringify.Result
