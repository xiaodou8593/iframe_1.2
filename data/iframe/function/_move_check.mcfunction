#iframe:_move_check
# 检查是否发生运动
# 传入玩家为执行者
# 输出<res,int,1w>, 移动距离平方和

function iframe:player_space/_get
data modify storage math:io xyz set from entity @s Pos
# x轴移动
execute store result score res int run data get storage math:io xyz[0] 100
execute store result score stemp_a int run data get storage iframe:io player.cache_pos[0] 100
scoreboard players operation res int -= stemp_a int
scoreboard players operation res int *= res int

# y轴移动
execute store result score stemp_a int run data get storage math:io xyz[1] 100
execute store result score stemp_b int run data get storage iframe:io player.cache_pos[1] 100
scoreboard players operation stemp_a int -= stemp_b int
scoreboard players operation stemp_a int *= stemp_a int
scoreboard players operation res int += stemp_a int

# z轴移动
execute store result score stemp_a int run data get storage math:io xyz[2] 100
execute store result score stemp_b int run data get storage iframe:io player.cache_pos[2] 100
scoreboard players operation stemp_a int -= stemp_b int
scoreboard players operation stemp_a int *= stemp_a int
scoreboard players operation res int += stemp_a int

# kvec移动
execute at @s positioned 0.0 0.0 0.0 run tp 0-0-0-0-0 ^ ^ ^1.0
data modify storage math:io xyz set from entity 0-0-0-0-0 Pos
execute store result score stemp_a int run data get storage math:io xyz[0] 100
execute store result score stemp_b int run data get storage iframe:io player.cache_kvec[0] 100
scoreboard players operation stemp_a int -= stemp_b int
scoreboard players operation stemp_a int *= stemp_a int
scoreboard players operation res int += stemp_a int

execute store result score stemp_a int run data get storage math:io xyz[1] 100
execute store result score stemp_b int run data get storage iframe:io player.cache_kvec[1] 100
scoreboard players operation stemp_a int -= stemp_b int
scoreboard players operation stemp_a int *= stemp_a int
scoreboard players operation res int += stemp_a int

execute store result score stemp_a int run data get storage math:io xyz[2] 100
execute store result score stemp_b int run data get storage iframe:io player.cache_kvec[2] 100
scoreboard players operation stemp_a int -= stemp_b int
scoreboard players operation stemp_a int *= stemp_a int
scoreboard players operation res int += stemp_a int