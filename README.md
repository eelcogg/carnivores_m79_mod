# Carnivores M79 Grenade Launcher Mod

**Love your [Hand Grenade](https://github.com/eelcogg/carnivores_handgrenade_mod), but tired of walking over to the dinosaur to give it to him?**

Ever hurled a grenade with every ounce of strength in your body, only to watch it land halfway between you and a T. rex?

And then, to your absolute horror, watched the T. rex meet you halfway?

**We heard you, folks. Mostly screaming, but we heard you.**

Introducing the **M79 Grenade Launcher** for *Carnivores: Dinosaur Hunter HD*. From the people who brought you the Hand Grenade comes a revolutionary new invention that takes the hand out of the equation.

Yours today for **zero credits**. We even throw in the first round. Well, *you* don’t have to throw it. That’s the whole point.

**M79 Grenade Launcher v0.7.4** · **PC port 2.7.0** · **Mod API 7**

[**Download M79.zip**](https://github.com/eelcogg/carnivores_m79_mod/raw/v0.7.4/M79.zip) · [Get the 2.7.0 PC port](https://github.com/DinoHunter213/Carnivores-Modding-API/releases/tag/v2.7.0)

## See it in action

![In-game footage of two shots and reloads during a hunt on the shoreline](M79-gameplay.gif)

Notice how the dinosaur comes in for a closer look during the reload. That’s the kind of product interest we usually only see at trade shows.

## But wait, there’s more!

- **Extended range!** Still missing dinosaurs the size of a school bus? Now you can do it from the other end of the parking lot.
- **Instant feedback!** The round explodes on first contact with a dinosaur, the ground, water or that one little branch you were absolutely certain you could clear.
- **Genuine single-shot action!** Enjoy a beautifully animated reload after every shot. Your quarry is free to use this time as it sees fit.
- **That unmistakable FOOMP!** Followed by a much louder noise and, conditions permitting, a brief opportunity to admire the local wildlife heading in every conceivable direction.

![Rendered views of the walnut finish, open launcher and gloved hand loading a round](M79-materials.png)

**What happened to the 2.5 seconds I had to reconsider?** We’ve eliminated the wait! Please do all your reconsidering in advance. A nearby explosion can take you out too.

![Rendered explosion with fire, dust, debris and drifting smoke](M79-explosion.gif)

The smoke hangs around for up to 3.5 seconds. The dinosaurs generally don’t.

*The shoreline hunt is actual gameplay. The model and explosion previews are external renders.*

## Installation

1. Download [**M79.zip**](https://github.com/eelcogg/carnivores_m79_mod/raw/v0.7.4/M79.zip) and leave it zipped.
2. Put it in the `mods` folder next to `carnivores.exe`. If you’re upgrading, replace the previous ZIP and keep only one copy enabled.
3. Enable **M79 Grenade Launcher** in **MODS** and restart the game.
4. Select **M79 Grenade Launcher** on the equipment screen.

**Can I bring my rifle?** The M79 takes the rifle slot, so the rifle gets the afternoon off.

**Can I bring my hand grenades?** Absolutely. The [Hand Grenade Mod](https://github.com/eelcogg/carnivores_handgrenade_mod) uses the pistol slot. The two mods work independently, but you can bring both if you’ve had a particularly bad day in the trophy room.

## For the curious

The [mod directory](mod/) contains the unpacked download. [main.lua](mod/main.lua) handles flight, impact and animal reactions. The [content folder](mod/content/) contains the equipment entry and the hidden entities used to display the round and explosion.

To package your edits, zip the contents of `mod/` with `mod.json` at the root of the archive. Built with the [Carnivores Modding API](https://dinohunter213.github.io/Carnivores-Modding-API/).

### Credits and reuse

Developed by eelcogg with AI assistance, based on the Hand Grenade Mod. Launch sound by [Sabian Hibbs (xFromarge1)](https://freesound.org/people/xFromarge1/sounds/520051/), opening and reload sounds by [Cthorthu](https://www.nexusmods.com/fallout4/mods/40134), and explosion audio by [The Audio Horizon SFX](https://www.youtube.com/watch?v=UYqNUo7GioU). Third-party audio retains its own terms. See [CREDITS.txt](mod/CREDITS.txt).
