# BnC-Immersive Multi Farm (work in progress)

A new farm type, **Immersive Multi Farm** (menu icon "IMF", first page of the farm list):
- **The farm** is Immersive Farm 2 Remastered.
- **More farms of their own** (each its own location), in Ben's grid:

```
                 Wild Haven
                     |
                Four Corners --- the farm (IF2R)
                     |
                   Acres          Beach Farm Remastered (by pad and minecart)
```
  Four Corners = Aimon's Mega Four Corners Farm, Wild Haven = Skell's Wild Haven Farm with all its fences off (no
  bundles; its crystal teleports later), Acres (Four Acres) and Beach Farm Remastered = their Clean versions. In game
  they're "Four Corners Farm", "Wild Haven Farm", "Acres Farm" and "Penguin Beach Farm" (Beach Farm Remastered).
  Puffin Beach Farm was removed (2026-12-18), along with the Puffin Beach Farm mod; Penguin Beach's yellow pad took
  its place in the warp cave.
  - Walking links: Wild Haven's south exit - Four Corners' north; Four Corners' south - Acres' north. The farm - Four
    Corners comes later; other exits (Penguin Beach's north one included) are blocked.
  - From Ben's marked-up screenshots (2026-12-15): each map's pad sits beside its own minecart; the rabbit statue marks where Warp Totem: Farm lands (`WarpTotemEntry`, also on the
    farm's Grampleton hub); Acres gets a stone bridge over the river below its cave; Beach Farm Remastered's starting
    cabin is at 77,15. Grandpa shrines are gone, and so are all fences inside the extra farms (MapTools keeps a fence only
    if removing it would open the map edge or a big area; Wild Haven loses all of them). The farm (IF2R) keeps its own
    fences, apart from the ones its config's "remove" options take out. Grampleton loses its inner
    fences too (`Grampleton_FenceRemovals.json`, built by MapTools).
  - White pads (2026-12-16): a grid of white pads beside each farm's coloured pad, 2 tiles apart, each linked to a
    pad out on that farm. Wild Haven: its teleport crystals are gone (the main one by the minecart for good), the
    other six are white pads. Acres: five (north stairs, north-west tunnel, the west field, at 33,60 above its little bridge, moved up right 2026-12-17; above the east beach; the south-west field below the trees), its
    two teleporting signposts and two extra minecarts gone, and a stone bridge north-south over the river
    below its cave. Penguin Beach: three (north-west
    gate, the west signpost's spot, south-east point). On the farm, the second white pad moved a tile left. Pads on
    dirt, sand, stone or a cave floor use Ben's own pad drawing (PadArt/pad_bare_white_template.png, its white
    turned each pad's colour); pads on grass keep the leafy edge.
  - Clutter gone (2026-12-17): Acres' hay bales, water troughs, baskets and barrels (and the shovel, plank and two
    blue flower clumps by the west field); Penguin Beach's barrels.
  - Ledges (2026-12-22): cliff rims that sat on the Front layer (drawn over you, not solid) and relied on fences, troughs
    or bushes are solid now and drawn under you, like the game's own (MapTools `SolidLedges`). Acres' last visible
    signpost (78,33) is gone.
  - The warp cave is always active, like the farms, so a farmhand's game doesn't have to ask the host for it on every
    trip. If you're ever invisible or can't move there for 1.5 seconds, the code part lets you go and logs why. Pads
    work at once; only the press that brought you, while still held, is ignored.
  - Horses don't swim: riding, pool entrances do nothing and you stay out of the deep water.
  - Water: these maps' water tiles didn't block walking (the game only blocks water marked so); every farm's water
    is blocked now, except stepping stones, bridges (and any water the map floors with wood, like Acres' little plank
    foot bridges) and the swimming spots (water reached from a pool entrance,
    like Penguin Beach's sea and Acres' sauna ponds). That swimming water is for swimmers: walking or riding you
    can't step into it (go in by the pool entrance, like the end of Penguin Beach's dock), and swimming you stay in it
    until you climb out at an entrance. The lightest blue water (shallows) is for wading anywhere, on foot or
    horseback: Penguin Beach's shore and its channel south over the sandbars, Acres' beach. The darker two
    blues are for swimming only. The map edges are blocked except the exits.
  - Penguin Beach plays the usual music, with ocean sounds on rainy days.
  - The tall painted flowers on Penguin Beach can be cut like small bushes (scythe, weapon or axe; fiber), and stay
    cut. Painted bushes and trees on all five farms become real ones (Destroyable Bushes Companion, Real Trees).
  - Each farm's cave door leads to a farm cave of its own (Wild Haven also keeps its grotto). Penguin Beach fishes and forages like Pelican Beach, with far less
  trash (casts that bring up trash are recast up to 3 times; crab pot junk 5%).

Getting around: IF2R's minecart tunnel on the farm leads into the **warp cave**, with a pad per farm; the minecarts;
Maps are built by MapTools (`farmgallery multi <out>`: MultiFarm.cs, MultiFarmParts.cs,
MultiFarmMore.cs), then copied into `assets`. Timing of the extra farms is logged each morning (`multifarm_timing`).

Installed in `Mods\BnC-ImmersiveMultiFarm` (map `BnC-ImmersiveMultiFarm` + code `BnC-ImmersiveMultiFarmCode`,
always together). Testing aids are in the separate `BnC-TestingToggler` mod.

## The farm (IF2R)
- IF2R's "remove" options built in: fences (shed front, animal area, left of field 1, backyard), both cherry trees
  and troughs, light debris.
- IF2R's minecart tunnel leads into the warp cave (walk in; the cave's exit brings you back out).
- The minecart network's farm stop, shown as "<farm name> Farm", is in a mine tunnel of its own just left of IF2R's
  (where the blue pad used to be); riders arrive just below it.
- White warp pads (click; walkable) in front of the tunnels: to IF2R's west tunnel and to its southeast tunnel (and back).
- All tunnel lanterns light up at night; the build checks every lantern tile exists (no error popups).
- Standard starting furniture in the farmhouse.
- Grandpa's shed stays on the farm as IF2R has it; IF2R's Bus Stop and Secret Woods edits apply for this farm type.
- Integrated Minecarts' "custom farm map" cart (your config: 112,50) is undone on this farm type.

## The warp cave
- The game's farm cave made a little larger (15x20), with a pad per farm as Ben described them (2026-12-15): blue to
  Four Corners (7,9; red until 2026-12-18); purple 2 squares above (7,6) to Wild Haven; dark green 3 squares right
  (11,9) to Grampleton Fields; orange 2 squares below (7,12) to Four Acres; yellow 2 left of orange (4,12) to Beach
  Farm Remastered (where Puffin Beach's blue pad was). Four Corners' own pad is blue too.

## Four Corners Farm (Aimon's map)
- Aimon's shrine removed: the notch in the cliff is filled from the natural wall beside it.
- A mine entrance (with a working lantern) at the top of the tunnel ring holds the "Four Corners Farm" minecart.
- Blue pad in the middle of the tunnel ring (in line with Aimon's pads either side), to the warp cave. Aimon's own tunnel pads work within Four Corners Farm.
- Aimon's cave door leads to a second farm cave; Demetrius asks about it (mushrooms or fruit bats).
- A farm of its own, always active, so it's in Robin's build menu (only on this farm type) and its crops and animals update while no one is
  there. Its silos and hay are its own. Weeds/stones, the Four Corners forage, fish and artifact spots, and night
  monsters come from the code part; crows, grass spreading and lightning from Extra Farmland.

## Grampleton Fields
- Only Integrated Minecarts' north-east stop is kept, called just "Grampleton Fields" (the West and South stops are
  switched off in its settings, kept by `StardewSettings`; the name comes from BnC-Integrated Minecarts Companion).
- Warp hub: 3 rows of 3 pads, 3 tiles apart, on the dirt spots by the north-east minecart (x 146/149/152, y 40/43/46).
  The top-right one is the dark green pad to the warp cave (this farm type only). Each of the other eight (white, any
  farm type) leads to a pad out in the fields, and back: by the railway in the west (24,13) and by the station (86,13);
  by the west path (29,106), by the signpost (82,90) and in the east fields (165,95); above the south-west cliffs
  (42,152), the south cliffs (97,142) and the stairs (165,135). Grampleton's own pad on the hill is left alone.

## Farmhands' cabins
Cabins across farms come from **BnC-Extra Farmland**, which works on any farm type:
- the cabin picker (a farmhand's first time playing, they choose their cabin's style, which farm it's on, and place
  it; weeds, stones and grass don't block it; zoom out / in buttons, bottom left, show a whole farm while placing);
- "home" is the farm your cabin is on: Warp Totem: Farm lands you by that farm's rabbit statue, and festivals,
  events and the Return Scepter send you to your cabin there;
- cabins can be built at Robin's on any farm, by farmhands too;
- Robin's "Move Buildings" view has a panel listing buildings on the other farms, to bring one over and place it.
Console: `farmland_cabin`.

Starting cabins (the new-game "Cabins" choice) are this mod's:
- **Close together**: all on the main farm, at IF2R's own nearby cabin spots (the game places them from the map).
- **Spread out**: one cabin per farm, where the farmhouse would go on that farm: Four Corners first, then any farm
  added later, then Grampleton Fields (south-west of its warp hub). Any left over stay at IF2R's spread-out spots on
  the main farm. Each farm's spot is the `BnC-ImmersiveMultiFarm/StartingCabin` custom field ("x y order") on its
  Data/Locations entry; see the placeholder in content.json for adding a farm.

## Everywhere
- Nothing can be built, placed or spawned on or around any warp pad, minecart or rabbit statue (on the farms and in
  Grampleton): the maps mark those tiles and the code refuses building and placing there. If a spawner puts something
  there anyway (weeds, stones, forage, grass, tree seeds, bushes), the host's game undoes it the moment it appears.
  Each morning (a new game's first day included) the host's game also sweeps those tiles of natural clutter: grass,
  weeds, stones, twigs, forage, trees, bushes (also ones spilling over from next door), stumps and boulders. Things
  players own (machines, chests, flooring, tilled soil, fruit trees) are never touched, and the pads stay walkable.
- Young wild trees (not fully grown) don't block a cabin being placed or moved; they're cleared with the other
  debris. Fruit trees still block.
- Clicking a warp pad brings your horse along if it's yours or the one you got off in the last 2 in-game hours,
  within 10 tiles. It can't go into the warp cave: it waits outside and comes along when you take a pad out, or
  appears one tile below you when you walk out of the cave's exit. A pad in the cave also brings your horse if it's
  within 10 tiles of the cave entrance on the farm. It's only put on solid ground (never water, e.g. after Aimon's
  boats). The host moves it, so the host needs the code part.
- Farmhands start their first day outside their cabin door, so the cabin can be moved.

## Still to do
- Walking link the farm - Four Corners. Uses for the six white pads in the warp cave.
- Wild Haven's benches: none found in the map (only bushes, rocks, crystals); Ben to point them out.

## Files
- `BnC-ImmersiveMultiFarm/`: content pack (maps, icon, pad art, neighbour-map and Grampleton patches, caves).
- `BnC-ImmersiveMultiFarmCode/`: code part (builds into `Mods\BnC-ImmersiveMultiFarm\BnC-ImmersiveMultiFarmCode`).
- `ImmersiveMultiFarm_*.png`, `FourCornersFarm_*.png`, `WarpCave_*.png`: renders of the maps.
- `old merged map/`: the earlier single merged map (Immersive Giga Farm), for reference.
- The maps are built by `..\MapTools` (`farmgallery multi <output folder>`; icon: `farmgallery igicon <out.png>`).
