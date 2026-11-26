execute at @e[tag=player] as @e[tag=camera,limit=1] run tp @s ~-3 ~5 ~-3

execute as @a[tag=playing] run rotate @s -45 45 
execute as @a[tag=playing] run function #player:movement


# Player setup
item replace entity @e[tag=player,limit=1] weapon.mainhand from entity @a[tag=playing,limit=1] weapon.mainhand
item replace entity @e[tag=player,limit=1] weapon.offhand from entity @a[tag=playing,limit=1] weapon.offhand

execute as @e[tag=player.interaction] on attacker at @e[tag=player] run function player:items/main
data remove entity @e[tag=player.interaction,limit=1] attack

tp @e[tag=player.interaction,limit=1] @a[tag=playing,limit=1]
