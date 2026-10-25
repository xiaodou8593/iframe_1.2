#iframe:_save_ender
# 保存当前末影箱
# 以玩家为执行者

function iframe:player_space/_get
data modify storage iframe:io player.cache_ender set from entity @s EnderItems
function iframe:player_space/_store