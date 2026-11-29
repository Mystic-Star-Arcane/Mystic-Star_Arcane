#priority 5555
#loader crafttweaker reloadable

import crafttweaker.event.PlayerRightClickItemEvent;

events.onPlayerRightClickItem(function(event as PlayerRightClickItemEvent) {
    if (isNull(event.player)) return;
    if (isNull(event.item)) return;
    if (event.item.definition.id != "contenttweaker:fiberglass") return;
    
    if (event.world.remote) return;
    
    val player = event.player;
    player.attackEntityFrom(<damagesource:outOfWorld>, 4);
});