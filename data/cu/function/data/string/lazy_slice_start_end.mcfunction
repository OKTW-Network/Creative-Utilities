# Reminder
#  The result cannot be reset if the function failed to instantiate.
#  Macros can cause the SNBT escape sequence to apply twice or conflict with something.
#   (See function cu:data/string/lazy_convert_to_string for more information.)
data remove storage cu:io data.string.lazy_slice_start_end.Result
data modify storage cu:internal dummy set value ''
$data modify storage cu:internal dummy set value '$(input)'
$return run data modify storage cu:io data.string.lazy_slice_start_end.Result set string storage cu:internal dummy $(start) $(end)
