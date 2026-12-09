scoreboard players reset #setup_condition cu-meta
datapack disable "file/Creative-Utilities"
datapack disable "file/Creative-Utilities.zip"
execute store success score #setup_condition cu-meta run datapack enable "file/Creative-Utilities" after "vanilla"
execute unless score #setup_condition cu-meta matches 1 store success score #setup_condition cu-meta run datapack enable "file/Creative-Utilities.zip" after "vanilla"
return run scoreboard players get #setup_condition cu-meta
