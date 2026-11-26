execute unless predicate player:movement/backward_right run return fail
data modify entity @e[tag=player,limit=1] Motion[2] set value -0.25d
data modify entity @e[tag=player,limit=1] Motion[0] set value -0.25d
rotate @e[tag=player,limit=1] 135 0