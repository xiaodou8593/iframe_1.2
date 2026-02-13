#iframe:_drop_items
# 生成掉落物
# 输入执行位置
# 输出<update_gui,int>

scoreboard players set update_gui int 1
execute if data storage iframe:io input[0] run function iframe:drop_item_loop