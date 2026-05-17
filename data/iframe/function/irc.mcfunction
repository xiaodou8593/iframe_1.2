#iframe:irc
# 玩家对交互实体右键
# advancement iframe:irc调用

execute as @e[type=minecraft:interaction,nbt={interaction:{}},tag=iframe_interaction] run function iframe:irc_func
advancement revoke @s only iframe:irc