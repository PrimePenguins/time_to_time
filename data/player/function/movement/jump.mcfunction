execute unless predicate player:movement/jump run return fail
execute as @e[tag=player,limit=1] if predicate player:is_on_ground run data modify entity @s Motion[1] set value 0.45
