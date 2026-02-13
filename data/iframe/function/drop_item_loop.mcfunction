#iframe:drop_item_loop
# iframe:_drop_items调用

tag @e[tag=result] remove result
summon item ~ ~ ~ {Tags:["result"],Item:{id:"minecraft:glass",count:1b}}
data modify entity @e[tag=result,limit=1] Item set from storage iframe:io input[0]

data remove storage iframe:io input[0]
execute if data storage iframe:io input[0] run function iframe:drop_item_loop