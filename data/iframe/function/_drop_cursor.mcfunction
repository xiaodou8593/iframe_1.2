#iframe:_drop_cursor
# 光标物品生成掉落物
# 输入执行位置
# 传入玩家为执行者

item replace entity 0-0-0-0-2 container.0 from entity @s player.cursor
item replace entity @s player.cursor with air
execute if items entity 0-0-0-0-2 container.0 *[minecraft:custom_data~{iframe_ui:1b}] run return fail
tag @e[tag=result] remove result
summon item ~ ~ ~ {Tags:["result"],Item:{id:"minecraft:glass",count:1b}}
item replace entity @e[tag=result,limit=1] container.0 from entity 0-0-0-0-2 container.0