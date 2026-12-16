# M79 Grenade Launcher

A single-shot launcher for **Carnivores Dinosaur Hunter HD** on the PC port. Each round follows a visible arc and explodes on first contact with terrain, water, objects or creatures.

![M79 gameplay in Carnivores Dinosaur Hunter HD showing two shots, impact effects and reloads](M79-gameplay.gif)

## Install v0.7.4

**[Download M79.zip](https://github.com/eelcogg/carnivores_m79_mod/raw/v0.7.4/M79.zip)** Â· PC port 2.7.0 Â· Mod API 7

1. Place the unopened M79.zip in the mods folder beside carnivores.exe. Replace older copies.
2. Enable M79 Grenade Launcher in the Mods menu and restart the game.
3. Select the M79 in the equipment menu. It shares the rifle slot, so choose one of the two for your hunt.

The [Hand Grenade Mod](https://github.com/eelcogg/carnivores_handgrenade_mod) is optional. The M79 has its own projectile, reload animation and sound effects.

## Model and impact effect

![First-person model, opening animation and reload](M79-materials.png)

![Preview of the overlapping flash, dust and lingering smoke](M79-explosion.gif)

Fire and smoke appear together. The dust spreads near the ground while the smoke rises and disperses over 3.5 seconds. The two images in this section are external renders. In-game lighting may differ.

## Development

The [mod directory](mod/) contains the unpacked files. To rebuild, zip its contents with mod.json at the archive root. Enable only one copy. Package validation and simulated Lua checks passed at 30, 60 and 144 FPS. The gameplay GIF above is captured in-game.

## Credits

Developed by eelcogg with AI assistance. Based on the Hand Grenade Mod. Launch sound by Sabian Hibbs (xFromarge1), opening and reload sounds by [Cthorthu](https://www.nexusmods.com/fallout4/mods/40134), explosion audio by The Audio Horizon SFX. See [credits and individual asset terms](mod/CREDITS.txt). Third-party audio retains its own terms.
