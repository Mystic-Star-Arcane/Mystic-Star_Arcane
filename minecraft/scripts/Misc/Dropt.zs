import mods.dropt.Dropt;

/*
Dropt.list("")
  .add(
      Dropt.rule()
      .matchDrops([])
      .addDrop(
          Dropt.drop()
          .items([])
      )
  );
*/

//精准采集 蕴魔土
Dropt.list("enchantedsoil")
  .add(
      Dropt.rule()
      .matchBlocks(["botania:enchantedsoil"])
      .replaceStrategy("REPLACE_ALL_IF_SELECTED")
      .addDrop(
          Dropt.drop()
          .selector(
              Dropt.weight(1), "REQUIRED"
          )
          .items([<botania:enchantedsoil>])
      )
  );