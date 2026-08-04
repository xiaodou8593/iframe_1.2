#iframe:ilc
# 玩家对交互实体左键
# advancement iframe:ilc调用

execute as @e[type=minecraft:interaction,nbt={attack:{}},tag=iframe_interaction] run function iframe:ilc_func
advancement revoke @s only iframe:ilc