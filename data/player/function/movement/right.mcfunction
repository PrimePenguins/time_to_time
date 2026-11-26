execute unless predicate player:movement/right run return fail

data modify entity @e[tag=player,limit=1] Motion[0] set value -0.25d
rotate @e[tag=player,limit=1] 90 0