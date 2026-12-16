# Music Lineup: how to add your songs

1. Put your song files in the `music` folder (next to this file). Use **.ogg**. (.wav works too, but it's much bigger.)
2. Open `music.json` and add one entry per song (copy the example).
3. Type `music_reload` in the SMAPI window, or restart the game. A brand-new song file sometimes needs a full restart.

## The modes

- **Lineup** (default): your song joins the game's day-song rotation. The game plays one day song per sunny day,
  cycling through every song that fits. Spring normally has 3 songs, so adding one song to spring makes it 4, and yours
  comes up every 4th sunny day. Day songs start in the morning, play again around noon and when you go outside,
  and stop when it gets dark. They play once and then stop, like the game's own.
- **Theme**: your song plays whenever you're in one of its `Locations` (and its other filters fit), and it loops,
  like the Saloon's music. It wins over that place's normal music. `Locations` is required.
  Add `"TakeTurns": true` to have it take turns with the place's own music instead, one per day
  (2 songs = every other day; every Theme with TakeTurns in the same place joins the turns).
- **JukeboxOnly**: not played anywhere on its own, only from the jukebox. Good for songs you haven't assigned yet.

Every song is also on the mini jukebox (and Gus's jukebox) unless you add `"Jukebox": false`.
`"Name"` sets the title shown on the jukebox.

## Filters (leave any out to mean "any")

| Field | Example | Meaning |
|---|---|---|
| `File` | `"rainy-day.ogg"` | File in the music folder (required) |
| `Mode` | `"Lineup"`, `"Theme"` or `"JukeboxOnly"` | See above |
| `Name` | `"HM64: Spring"` | Title on the jukebox. Defaults to the Id |
| `Jukebox` | `false` | Keep this song off the jukebox |
| `TakeTurns` | `true` | Theme only: share the days with the place's own music |
| `Seasons` | `["spring", "fall"]` | spring, summer, fall, winter |
| `Locations` | `["Farm", "Town"]` | Internal place names. Stand there and type `music_list` to see the name |
| `Weather` | `["Sun", "Wind"]` | Sun, Rain, Storm, Snow, Wind, GreenRain |
| `From` / `To` | `600` / `1300` | Game time: 600 = 6am, 1300 = 1pm, 2400 = midnight |
| `DaysOfWeek` | `["Saturday", "Sunday"]` | Days of the week |
| `Condition` | `"YEAR 2"` | Any extra game condition ("game state query"), for anything else |
| `Loop` | `true` | Override looping (Lineup songs don't loop, Themes do) |
| `Id` | `"MyFarmSong"` | Name used by `music_play`. Defaults to the file name |
| `Enabled` | `false` | Turn a song off without deleting it |

**Rain:** on rainy days the game plays rain sounds instead of a day song, so Lineup songs never play in rain.
To have music in the rain, use a Theme with `"Weather": ["Rain", "Storm"]`.

## Examples

```json
"Songs": [
  { "File": "morning-coffee.ogg", "Seasons": ["spring", "summer"], "From": 600, "To": 1100 },
  { "File": "winter-walk.ogg", "Seasons": ["winter"], "Weather": ["Snow"] },
  { "File": "rainy-farm.ogg", "Mode": "Theme", "Locations": ["Farm"], "Weather": ["Rain", "Storm"] },
  { "File": "beach-vibes.ogg", "Mode": "Theme", "Locations": ["Beach"], "Seasons": ["summer"] },
  { "File": "HM64/hm64-the-bar.ogg", "Mode": "Theme", "Locations": ["Saloon"], "From": 1700, "TakeTurns": true }
]
```

Put a comma between entries, and none after the last one.

## SMAPI commands

- `music_list`: where you are, your songs, which ones fit right now, and today's day-song pick here.
- `music_play <id>`: play one of your songs now, to check it sounds right.
- `music_reload`: re-read music.json.

## Good to know

- Music is per player. Chels only hears your songs if the same files and music.json are in her Mods folder too.
- Files can be in subfolders of `music`, e.g. `"File": "HM64/hm64-village.ogg"`.
- Tip for .ogg files: 44.1 kHz stereo, around 128-192 kbps, keeps files small. Audacity can export .ogg.
