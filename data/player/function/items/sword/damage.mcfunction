execute if score $sword.cooldown game.info matches 1.. run return fail
execute if score $sword.cooldown game.info matches ..0 run function player:items/sword/cooldown
swing @e[tag=player,limit=1] mainhand whack 5
# Summon entity markers for damage

summon marker ^-1 ^ ^1 {Tags:["sword.damage.temp"]}
summon marker ^ ^ ^1.5 {Tags:["sword.damage.temp"]}
summon marker ^1 ^ ^1 {Tags:["sword.damage.temp"]}
# run particles & damage the entities
execute as @e[tag=sword.damage.temp] at @s run particle sweep_attack ~ ~ ~ 0 0 0 0 2 force @a
$execute as @e[tag=sword.damage.temp] at @s as @e[tag=!player,distance=..1.5] run damage @s $(dmg) player_attack by @e[tag=player,limit=1] from @e[tag=player,limit=1]

kill @e[tag=sword.damage.temp]
