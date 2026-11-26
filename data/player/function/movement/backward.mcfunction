execute unless predicate player:movement/backward run return fail
data modify entity @e[tag=player,limit=1] Motion[2] set value -0.25d
rotate @e[tag=player,limit=1] 180 0
