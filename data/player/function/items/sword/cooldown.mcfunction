scoreboard players add $sword.cooldown game.info 1
execute if score $sword.cooldown game.info matches 10.. run return run scoreboard players set $sword.cooldown game.info 0
function player:items/sword/cooldown