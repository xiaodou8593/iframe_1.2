#iframe:_re_ender
# 返还暂存的末影箱物品
# 以玩家为执行者

function iframe:_clear_ender
function iframe:player_space/_get
data modify storage iframe:io ender set value []
data modify storage iframe:io ender set from storage iframe:io player.cache_ender
execute if data storage iframe:io ender[0] run function iframe:ender_loop