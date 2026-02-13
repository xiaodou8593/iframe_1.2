#iframe:_move_rec
# 记录运动信息
# 传入玩家为执行者

function iframe:player_space/_get
data modify storage iframe:io player.cache_pos set from entity @s Pos
execute at @s positioned 0.0 0.0 0.0 run tp 0-0-0-0-0 ^ ^ ^1.0
data modify storage iframe:io player.cache_kvec set from entity 0-0-0-0-0 Pos
function iframe:player_space/_store