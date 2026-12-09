# Known issue
#  MC-259032 "/data produces a positive result for low negative numbers", fixed in 26.1 Snapshot 6 (pack format 99.0).
# Reminder
#  The result cannot be reset if the function failed to instantiate.
#  $(value) will be floored during the process.
#  Returned value is not as precise as the result value.
data remove storage cu:io data.digit.lazy_scale_float.Result
data modify storage cu:internal dummy set value 0
$data modify storage cu:internal dummy set value $(value)
$execute store result storage cu:io data.digit.lazy_scale_float.Result float $(scale) run data get storage cu:internal dummy
return run data get storage cu:io data.digit.lazy_scale_float.Result
