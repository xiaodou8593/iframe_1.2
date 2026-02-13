#iframe:_inv
# 保存当前物品栏
# 以玩家为执行者

function iframe:player_space/_get
data modify storage iframe:io player.cache_inv set from entity @s Inventory
data modify storage iframe:io temp_equ set value {}
data modify storage iframe:io temp_equ set from entity @s equipment
data modify storage iframe:io temp_equ.head.Slot set value 103b
data modify storage iframe:io temp_equ.chest.Slot set value 102b
data modify storage iframe:io temp_equ.legs.Slot set value 101b
data modify storage iframe:io temp_equ.feet.Slot set value 100b
data modify storage iframe:io temp_equ.offhand.Slot set value -106b
data modify storage iframe:io player.cache_inv append from storage iframe:io temp_equ.head
data modify storage iframe:io player.cache_inv append from storage iframe:io temp_equ.chest
data modify storage iframe:io player.cache_inv append from storage iframe:io temp_equ.legs
data modify storage iframe:io player.cache_inv append from storage iframe:io temp_equ.feet
data modify storage iframe:io player.cache_inv append from storage iframe:io temp_equ.offhand
function iframe:player_space/_store