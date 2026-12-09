scoreboard objectives add cu-meta dummy
scoreboard players set #setup_condition cu-meta 1
reload
return run scoreboard players get #setup_condition cu-meta
