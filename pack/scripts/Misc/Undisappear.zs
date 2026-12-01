events.onItemExpire(function(event as crafttweaker.event.ItemExpireEvent){
    if
    (([
        "astralsorcery:itemcelestialcrystal",
        "astralsorcery:itemtunedrockcrystal",
        "astralsorcery:itemtunedcelestialcrystal",
        "botania:terrapick"
    ] as string[]) has event.item.item.definition.id)
    {
    event.extraLife=60000;
    event.cancel();
    }
});