# WadFusion Changelog

## Unreleased Changes
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.6.1...HEAD)
- Added support for Kick Attack.
- Added "Master Levels in Full Run" option.
- Rewrote how the title screens and episode endings are handled.
  - Time spent on title screens won't be added to the total time played.
  - Title screens won't create broken autosaves.
  - Title screens won't force pistol starts.
  - The titlepic won't be shown for one tick when title screens are disabled.
  - Players will now disconnect from a server at the end of a Full Run.
- Made all "forced" pistol starts optional.
  - This means that if you absolutely do not want to play the game with the
    intended progression, you can disable the "Pistol start scripts"
    compatibility option and have a persistent inventory through all of the
    Master Levels, or through all of the 221 levels in Full Run.
- Added "Show negative health" option for the alternate fullscreen HUD.
- Made the weapon slots in the alternate fullscreen HUD show which weapon is
  being switched to as the current weapon is lowered.
- Improved how custom weapons are handled by the weapon slots in the alternate
  fullscreen HUD.
- Made the deathmatch frags icon in the alternate fullscreen HUD animated.
- Added support for "sigil_mp3" and "sigil2_shreds" filenames.
- Added Italian localisation. (by STHX)
- Added partial Dutch localisation. @BVH1999
- Updated German localisation. @Meerschweinmann

## [WadFusion 1.6.1](https://github.com/Owlet7/wadfusion/releases/tag/v1.6.1) — [18 May 2026](https://github.com/Owlet7/wadfusion/tree/v1.6.1)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.6.0...v1.6.1)
- HOTFIX: Added support for LZDoom 4.14.3a.

## [WadFusion 1.6.0](https://github.com/Owlet7/wadfusion/releases/tag/v1.6.0) — [18 May 2026](https://github.com/Owlet7/wadfusion/tree/v1.6.0)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.5.1...v1.6.0)
- Removed ID24 actors, as they were merged into GZDoom / UZDoom.
  - **A dev build of UZDoom 5.0.0 must be used! GZDoom is no longer supported!**
  - **An alternate version with ID24 actors is also provided for the UZDoom**
    **4.14.3 stable build.**
- Added support for Sigil v1.23.
  - Like with Sigil II, the new "registered" MP3 version isn't supported on its
    own. The freeware version must be used to export the campaign, while the MP3
    version will only be used to export the alternate music.
  - The update from v1.21 to v1.23 only features a filename change, changes to
    the compatibility version (which isn't supported by Fusion), and a
    repackaging of the MP3 music, so you can safely ignore it when updating.
  - The version of Sigil that is included in DOOM + DOOM II (v1.22) has map
    fixes that weren't carried over into v1.23, so it remains the recommended,
    effectively most up-to-date version.
- All the various filenames used by Sigil's releases are now supported without
  renaming.
- Added title screen when starting new games.
  - Added "Intro title screens" compatibility option to automatically skip them.
- Added "Intro stories" option to include "intermissions" at the start of
  campaigns, with story texts taken from each games' instrustion manuals.
  - Requires title screens to be enabled.
- Added an option to toggle between Xaser's order for the Master Levels, and the
  Rejects order.
  - Added optional story intermissions for the Master Levels Rejects map order,
    with text taken from their readme files.
  - Removed Master Levels Rejects sub-episodes from the episodes menu.
- Added "Full Run" options.
  - If enabled, the next episode will start automatically after an ending.
  - The order in which the episodes are played can be switched between "Default
    order", which is the order in which they are listed on the "New Game" menu,
    "Chronological order", or "Release order".
- Added a compatibility option to apply the Sigil II Spiderdemon buff globally.
  - The buffed Spiderdemon is now a separate actor.
- Added "Music substitutions" compatibility options.
  - These can be used to force Final DOOM music in DOOM II on a per-map basis.
- Moved all texture substitution options to a sub-menu.
- Fixed extreme slowdowns when music volume was muted.
- Fixed two Legacy of Rust textures that wouldn't render.
- Fixed a softlock in Legacy of Rust's MAP09.
- Fixed the background graphics in Final DOOM's endings.
- Removed `SKY1` from the Legacy of Rust list in the texture replacements
  script. Not sure how it got there.
- Added options to view the original credits graphics in the respective games'
  credits menus.
- Removed superfluous and hacky controller support from the credits menus.
  - Menus can be scrolled natively with the L1 and R1 controller buttons.
- Renamed "Xbox Port Level Designers" credits to "Additional Level Designers".
- Removed the forced "NoJump" and "NoCrouch" properties from all maps.
- Replaced the ENDOOM screen.
- Added an option to view all the "Help" screens.
- Added "ID24 status bars" compatibility option.
- Added an option to show both the medikit and the mug shot in the alternate
  fullscreen HUD.
- Disabled map author names on the intermission screens.
  - This is needed for compatibility with WADs that don't use MAPINFO to change
    map titles. All the maps still have author credits attributed to them in
    Fusion's own MAPINFO, but they are now hidden.
- Added "Show map author" option for the alternate fullscreen HUD.
- Added "Show skill level" option for the alternate fullscreen HUD.
- Added "Don't offset map info" option for the alternate fullscreen HUD.
- Added "Show current ammo in list" option for the alternate fullscreen HUD.
- Renamed "Ammo pool" to "Ammo list".
- Localised some menu and HUD elements.
- Added partial Brazilian Portuguese localisation. @maverick-hunter
- Updated German localisation. @Meerschweinmann
- Updated Russian localisation.
- Updated Polish localisation (machine translation).
- Combined the transparency options for some alternate fullscreen HUD elements.
- Made some of the fonts on the alternate fullscreen HUD non-monospace.
- Moved the keys HUD element on the alternate fullscreen HUD to the left of the
  ammo display.
- Made the ammo counter on the alternate fullscreen HUD gold coloured when that
  ammo type is full.
- Adjusted the inactive weapon slots on the alternate fullscreen HUD to be more
  visible.
- Adjusted the positioning of the ammo pool on the alternate fullscreen HUD.
- Added `-h` and `--help` command line arguments. If used, the script will list
  the available command line arguments, and then exit.
- Added `--version` command line argument. If used, the script will print the
  version number, and then exit.
- Added `-w` and `--wads` command line arguments that can be used to specify
  directories in which the script should search for WADs. Can be used multiple
  times.
- Added `-p` and `--patch` command line arguments. If used, the script will
  attempt to patch an existing IPK3 without needing to extract the WADs again.
  - Due to the restructuring of files in this update, I would recommend doing a
    "clean install" anyway if possible. Things should still work if you don't.
- Added `-d` and `--deflate` command line arguments. If used, the IPK3 will be
  generated with DEFLATE compression.
  - The IPK3 will now use Store compression by default. That means the file will
    be about 10% larger, but the time it takes to generate should be three times
    shorter.
- Added `-e` and `--extract-only` command line arguments. If used, the
  pre-authored lumps will be skipped when generating an IPK3, and only the
  extracted WAD data will be included (and also IWADINFO and TEXTURES lumps).
  - This should only be useful for developers, to test changes quickly without
    packaging them.
- Rewrote how texture definitions are included when generating the IPK3.
- The WadFusion version will now be printed out in GZDoom's console on startup.

## [WadFusion 1.5.1](https://github.com/Owlet7/wadfusion/releases/tag/v1.5.1) — [03 May 2025](https://github.com/Owlet7/wadfusion/tree/v1.5.1)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.5.0...v1.5.1)
- Downgraded ZScript version to 4.14.1, so GZDoom v4.14.2 could be used.
- The Master Levels' MAPINFO definitions now also use `SKY*` instead of the
  custom skies, and the correct skies are now set by the texture substitution
  compatibility options. Will this be useful to anybody, ever? No! Did I do it
  anyway for the sake of completion? Yes!
- If only DOOM 1 is present, `D_INTRO` will be used instead of `D_DM2TTL`.
- Fixed boss specials not triggering in certain mods in `E4M6` and `LR_MAP13`.
- Added player obituaries to the ID24 monsters.
- Added German localisation. @Meerschweinmann
- Updated Russian localisation.

## [WadFusion 1.5.0](https://github.com/Owlet7/wadfusion/releases/tag/v1.5.0) — [22 April 2025](https://github.com/Owlet7/wadfusion/tree/v1.5.0)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.4.4...v1.5.0)
- Removed `id1-res.wad` and `id24res.wad` requirement for Legacy of Rust.
  - Instead of extracting DeHackEd lumps, the Legacy of Rust monsters and
    decorations have been remade as ZScript actors. These will be removed when
    or if they get added to GZDoom.
  - Instead of extracting HUD elements from `id24res.wad`, they were taken from
    the ID24 0.9.1 specification's resources.
- Since WadFusion is now different enough from WadSmoosh to not be backwards
  compatible with it, the gametype has been changed from
  `doom.id.wadsmoosh.fusion` to `doom.id.fusion`.
  - **Existing saves and autoloads will need to be moved!**
  - **Fusion mods that use the lump filtering feature will need to be updated!**
- Removed "DOOM II custom sky compatibility" option.
  - Renamed DOOM II's skies back to `SKY1`, `SKY2`, and `SKY3`.
  - Renamed DOOM 1's skies to `DSKY1`, `DSKY2`, and `DSKY3`.
  - DOOM II's sky textures are now treated as the "default" ones.
  - DOOM 1's, TNT's, and Plutonia's MAPINFO definitions now use `SKY*` skies.
    The correct skies are now set by the texture substitution compatibility
    options. This was done for better compatibility with texture replacing mods.
  - Added DOOM 1 skies to the "Texture substitutions in all levels" options.
- Removed CONBACK texture, as it caused issues with mod compatibility.
- Added an option to use the original ID24 actors transparency.
- Fixed DOOM 1 boss specials not triggering in certain mods.
- Added ResetItems property to the Master Levels.
- Don't force pistol start on Bad Dream.
- Rewrote how weapon slots are drawn in the alternate fullscreen HUD.
  - The weapon slots should now work with any modded weapons.
  - Moved keys to the right to not obscure the weapon slots.
- Updated widescreen DOOM 1 titlepic and help graphics. @Meerschweinmann
- Updated Polish localisation. @justtoask
- Added `-v` and `--verbose` command line arguments. If used, all the logged
  information will be printed out.
- The script won't show the "Skipping Master Levels Rejects" error if none of
  the rejects WADs are even present.
- The `M_DOOM` logo graphics of each game will now be extracted.
  - Currently not used for anything.

## [WadFusion 1.4.4](https://github.com/Owlet7/wadfusion/releases/tag/v1.4.4) — [02 April 2025](https://github.com/Owlet7/wadfusion/tree/v1.4.4)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.4.3...v1.4.4)
- Fixed Master Levels TEXTURES definition not getting copied.
- Fixed powerup item animations playing when paused in software mode.
- Fixed wrong skies in two `iddm1.wad` maps.
- Updated Master Levels Rejects episode titles to fit in one line.
- Updated Polish localisation.
- Updated widescreen graphics. @Meerschweinmann
  - Updated the registered DOOM titlepic.
  - Removed the "v1.2" label from the SIGIL titlepic.
- `doom_fusion_widescreen_gfx.pk3` is now bundled with the releases.
- The dummy file in the `source_wads` folder now lists recommended WADs.
- The Windows installer now has WadFusion's resources bundled.
- Changed compatibility warning text colour from gold to white.
- Reordered some credits.

## [WadFusion 1.4.3](https://github.com/Owlet7/wadfusion/releases/tag/v1.4.3) — [25 March 2025](https://github.com/Owlet7/wadfusion/tree/v1.4.3)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.4.2...v1.4.3)
- Title, credits, and help screens will now get extracted from every game.
- Added support for using the `doomu.wad` filename for The Ultimate DOOM.
  - Both registered DOOM and The Ultimate DOOM can be included at the same time.
    Both versions' title, credits, and help screens will get extracted.
- The Sigil MP3 soundtracks now also replace S_INTRO and S2_INTRO.
- Extract `iddm1.wad`'s DeHackEd lump if `id1-res.wad` isn't included.
- The colormap from the KEX version of `extras.wad` will now get extracted.
  - Colormaps aren't really used by GZDoom, but we extract it just in case.
- Improved WAD prerequisites detection.
  - Refactored a large portion of the main Python script.
- Fixed potential VM execution abort in the event handler.
- Corrected the dimensions of a Master Levels sky texture.
- Updated @Meerschweinmann's Ultra-Widerpix854 widescreen assets.
- Updated localisations.
- Specified Deflate compression method for ZIP archives.
- Added a platform independent release with the raw Python scripts.

## [WadFusion 1.4.2](https://github.com/Owlet7/wadfusion/releases/tag/v1.4.2) — [06 March 2025](https://github.com/Owlet7/wadfusion/tree/v1.4.2)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.4.1...v1.4.2)
- Added support for @Meerschweinmann's Ultra-Widerpix854 widescreen assets.
  - They are now bundled with WadFusion as `doom_fusion_widescreen_gfx.pk3`,
    which will get autoloaded if it's added to GZDoom's file directories.
  - GZDoom's own widescreen assets are now disabled in Fusion.
- The IDKFA soundtrack now also replaces D_INTRO.
- Fixed incorrect logic for switching the IDKFA soundtrack in Final DOOM.
- Fixed float truncation warnings in the custom HUD script.
- Fixed credits labels for Sigil.
- Specified UTF-8 encoding for the log file.
- Every supported WAD that's found is now logged.
- The temp folder now gets deleted after the script finishes.

## [WadFusion 1.4.1](https://github.com/Owlet7/wadfusion/releases/tag/v1.4.1) — [04 March 2025](https://github.com/Owlet7/wadfusion/tree/v1.4.1)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.4.0...v1.4.1)
- Added H_INTRO to the list of music that shouldn't loop.
- Added checks for if doom.wad is the shareware version.
- The Python script will now only print out errors while processing WADs.
  - Everything else is still logged to the log file.
  - Python and OS versions now get logged.

## [WadFusion 1.4.0](https://github.com/Owlet7/wadfusion/releases/tag/v1.4.0) — [02 March 2025](https://github.com/Owlet7/wadfusion/tree/v1.4.0)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.3.0...v1.4.0)
- Removed Legacy of Rust weapons code—it is now included in GZDoom.
  - **GZDoom must be updated to version 4.14.1!**
- Added new optional alternate fullscreen HUD.
- Added an option to only apply the fullscreen HUD horizontal offset in
  fullscreen video mode.
- Added an option to reset all of WadFusion's options to their defaults.
- Added WadFusion options to the simple options menu.
- Added an option to view the "Read This!" menu from the compatibility menu.
- Fixed keys not being affected by the fullscreen HUD horizontal offset option.
- Fixed looping title music.
- Fixed not all required assets being extracted if only Final DOOM is used.
- Master Levels Rejects episode definitions should only be applied now if all of
  their requirements are met.
- Refactored all of the ZScript code.
  - All of the custom console variables were renamed and thus will be reset!

## [WadFusion 1.3.0](https://github.com/Owlet7/wadfusion/releases/tag/v1.3.0) — [29 January 2025](https://github.com/Owlet7/wadfusion/tree/v1.3.0)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.2.1...v1.3.0)
- Added compatibility option to force texture substitutions on all levels.
  - Enabling this option disables the regular texture substitution.
  - This feature was added for compatibility with mods that target Final DOOM,
    DOOM 1, or Legacy of Rust.
  - Each texture substitution can be toggled individually, in case a mod needs
    to replace some of them.
- Added compatibility option to disable WadFusion scripts that handle music
  changing and map transitions.
- Moved all compatibility options to a sub-menu.
- Created an autoload sub-category for DOOM Fusion. If you wish to add files to
  be autoloaded only with DOOM Fusion, they can be added under a section titled
  `[doom.id.wadsmoosh.fusion.Autoload]`.
  - Existing saves need to be moved from the `doom.id.wadsmoosh` subfolder to
    the new `doom.id.wadsmoosh.fusion` subfolder.
- Updated localisations (Polish by @justtoask).
- Corrected a typo in E6M3's level title, again.

## [WadFusion 1.2.1](https://github.com/Owlet7/wadfusion/releases/tag/v1.2.1) — [06 December 2024](https://github.com/Owlet7/wadfusion/tree/v1.2.1)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.2.0...v1.2.1)
- Added Final DOOM map fixes from the id Anthology / GOG / KEX versions.
  - Removed redundant duplicate secrets from tnt.wad MAP10.
  - Added deathmatch spawns to plutonia.wad MAP12 and MAP23.
  - These fixes are only applied to the original version of Final DOOM.
- Removed forced pistol start from THE_EVIL (ML_MAP43).
- Added Polish localisation. Thanks to @justtoask for the translation.
- Updated Russian localisation.
- Corrected a typo in E6M3's level title.
- Moved WidePix readme to the licenses folder.

## [WadFusion 1.2.0](https://github.com/Owlet7/wadfusion/releases/tag/v1.2.0) — [19 October 2024](https://github.com/Owlet7/wadfusion/tree/v1.2.0)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.1.1...v1.2.0)
- Renamed the IPK3 that WadFusion generates to `doom_fusion.ipk3`. Renamed the
  resulting game to "DOOM Fusion".
- Added support for E1M8B and E1M4B, John Romero's levels that were made as a
  warm-up exercise for the cancelled game Blackroom. Enabling them in the
  options will replace the corresponding level in the Knee-Deep in the Dead
  episode. Thanks to @domyoji81 for implementing the feature.
- Fixed Legacy of Rust flame projectiles going through teleporters.
- If included, Andrew Hulshult's IDKFA soundtrack won't be enabled by default
  anymore. Enable it in the WadFusion options if you wish to use it!
- Will no longer attempt extracting widescreen status bars from the Unity
  versions of Final DOOM, as they don't have them. Will only do so with the KEX
  versions.
- Updated ENDOOM screen with Legacy of Rust credits.

## [WadFusion 1.1.1](https://github.com/Owlet7/wadfusion/releases/tag/v1.1.1) — [09 October 2024](https://github.com/Owlet7/wadfusion/tree/v1.1.1)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.1.0...v1.1.1)
- Enabled the "Master Levels texture substitutions" option in WadFusion Options.
- Added SIGIL localisations from the DOOM + DOOM II port.

## [WadFusion 1.1.0](https://github.com/Owlet7/wadfusion/releases/tag/v1.1.0) — [08 October 2024](https://github.com/Owlet7/wadfusion/tree/v1.1.0)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.0.1...v1.1.0)
- Added support for the Master Levels rejects.
  - Christen Klie's rejected levels (device_1.wad, cpu.wad, dmz.wad,
    e_inside.wad, cdk_fury.wad, hive.wad).
  - Tom Mustaine's rejected Doom2 Map14 Homage (twm01.wad).
  - Jim Flynn's Titan series of maps (mines.wad, anomaly.wad, farside.wad,
    trouble.wad).
  - The rest of John Anderson's Inferno series (dante25.wad, achron22.wad).
    Ultimate Doom the Way id Did's E4M8 substitutes the final map (udtwid.wad).
  - The rejected levels from Sverre André Kvernmo's Cabal series (caball.wad).
- Added optional kill count fix — enemies that are revived (e.g. by an
  Arch-Vile, or on Nightmare skill) or summoned (e.g. by the Icon of Sin) won't
  count towards the level's statistics and end of level tally.
- DOOM + DOOM II Update 1 support.
- Added CONBACK graphic.
- Corrected typo in "Mephisto's Maosoleum".
- Added localisations for the Master Levels ending from the KEX port.
- Will now extract widescreen status bar from Unity/KEX versions of Final DOOM.
- Will now check if doom2.wad is present before copying LoR scripts.
- Simplified Xbox map extraction.
- iddm1.wad will no longer count towards the number of extracted episodes, since
  it won't show up in the in-game menu.
- The timer will now start only after the user presses Y to proceed.
- Moved story text to language.story.csv file.
- Updated Omgifol library to version 0.5.1.
- Dropped Python 2 support.
- Updated the Windows executable to Python 3.13.0.

## [WadFusion 1.0.1](https://github.com/Owlet7/wadfusion/releases/tag/v1.0.1) — [30 September 2024](https://github.com/Owlet7/wadfusion/tree/v1.0.1)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/v1.0.0...v1.0.1)
- Enabled Remix soundtrack in TNT Evilution.
- Fixed map names in LoR intermission scripts.
- Improved LoR HUD logic.
- Removed redundant localisation strings.

## [WadFusion 1.0.0](https://github.com/Owlet7/wadfusion/releases/tag/v1.0.0) — [22 September 2024](https://github.com/Owlet7/wadfusion/tree/v1.0.0)
[**Full Changelog**](https://github.com/Owlet7/wadfusion/compare/963b5f47e631494e0b55930ace8f286ccd377574...v1.0.0)
- Now that WadSmoosh has ended its development, forked and rebranded the project
  under a new name — WadFusion.
- Updated the project's license to the GNU GPLv3 or later.
- Added support for Legacy of Rust.
  - Can extract from id1.wad and iddm1.wad. id1.wad requires also having
    id1-res.wad and id24res.wad.
  - Ported the new Incinerator and Calamity Blade weapons to ZScript versions
    that don't replace the Plasma Rifle and BFG 9000. @jdbrowndev.
  - New status bar with support for Fuel ammo. Can be toggled to always display
    it, or only in Legacy of Rust episodes.
  - Implemented support for Andrew Hulshult's alternate "IDKFA" soundtrack,
    which can be extracted if the KEX extras.wad is present, and can be toggled
    from the options menu.
- Added support for extracting masterlevels.wad from the KEX release.
  - Added intermission text for entering the teeth.wad secret level.
  - Replaced the sky texture in bloodsea.wad and mephisto.wad to RSKY3, to match
    the Hell setting and the rest of the Cabal campaign.
  - Changed the D_RUNNIN music used in these Master Levels to the tracks chosen
    in the KEX version — canyon.wad, catwalk.wad, fistula.wad, combine.wad,
    subspace.wad, paradox.wad, subterra.wad, garrison.wad, manor.wad, ttrap.wad.
    If Doom 1 isn't present, WadFusion will duplicate D_RUNNIN in place of its
    used tracks.
  - Reverted the music used in mephisto.wad back to D_SHAWN.
  - Removed support for custom level orders.
- Sigil's MP3 soundtrack now gets extracted alongside the MIDI soundtrack. Its
  soundtrack now gets loaded by an EventHandler, rather than being defined in
  MAPINFO. Sigil and Sigil II can have their soundtracks toggled separately from
  the options menu. Sigil II's MP3 version is now only used for music
  extraction, all the other data gets extracted from the MIDI version only.
- Made the entrances to the Xbox secret levels toggleable through the use of a
  LevelPostProcessor script, instead of modifying the WADs.
- Extended GZDoom's fixes for MAP33 to the other versions of the map.
- Removed Ultra-Violence+ skill. It was redundant, since GZDoom already has a
  gameplay option that accomplishes the same thing.
- Fixed "VM execution aborted: tried to read from address zero" error related to
  Sigil II's Spiderdemon buff.
- Resolved all remaining texture conflicts between Doom, Doom II, and Final
  Doom.
- Corrected minor errors in several texture definitions.
- Removed redundant AASTINKY and AASHITTY texture definitions which overrode the
  null texture definitions. This caused some linedefs to become visible when
  they weren't intended to be.
- Renamed TNT and Master Levels sky textures for better consistency.
- Changed the sky texture in E1M10 to SKY3, which was the originally intended
  texture.
- Reverted the sky texture in NV_MAP04 back to RSKY1. The use of RSKY3 for that
  map in the Unity / KEX versions is almost certainly erroneous.
- Replaced the TITLEPIC with an ultrawide one based on WidePix, to fit in with
  GZDoom's widescreen support.
- When using the Unity / KEX version WADs for widescreen asset extraction, they
  now have to be named doomunity.wad / doomkex.wad,
  doom2unity.wad / doom2kex.wad, etc. instead of doomu.wad, doom2u.wad, etc.
  This change was made because these are the file names that GZDoom uses, and to
  avoid confusion with The Ultimate Doom.
- WadFusion will now always attempt to extract NRFTL's INTERPIC when nerve.wad
  is included.
- Added titlepatches for levels that didn't have them, or had ones that used
  wrong fonts (e.g. NRFTL, Sigil II).
- Refactored the language lump into a CSV file, for better localisation support.
- Added Russian localisation.
- Redid credits menus with localisation support. Thanks to @Shockwave_S08 for
  help with Legacy of Rust credits implementation and suggestions.
- Added credit to David Blanshine for E1M10 co-authorship.
- Added credit to Bob Mustaine for paradox.wad co-authorship.
- Renamed John "Dr. Sleep" Anderson to just John Anderson, as that's how he was
  credited in the original game.
- Renamed Jim Mentzer to David J. Hill. Mentzer is Hill's alias, according to
  the Doom Wiki.
- Changed all instances of "Doom" to "DOOM", "Sigil" to "SIGIL", etc.
- Reverted changes to the "Which episode?" menu. Trying to fit everything on one
  screen with the regular big Doom font is a losing battle.
- Renamed "The Master Levels" to "Master Levels" in the "Which episode?" menu.
- Added an option to swap health and armour in the fullscreen HUD.
- Added a horizontal offset option for the fullscreen HUD, for ultrawide
  displays.
- The status bar icons in extras.wad will now be imported for custom status bars
  to use.
- WadFusion will now remove temp files after it finishes executing its script.
- Increased ZScript version to 4.13.0, to force bug fixes related to Legacy of
  Rust. This version of GZDoom is currently only available as development
  builds.
- Known bug: The drag on the lava floor in LR_MAP08 isn't strong enough.

<details>
<summary>WadSmoosh versions</summary>

## WadSmoosh 1.41 — 31 December 2023
- fixed SW*BRN1 -> SW*BRWN1 doom1 switch texture replacement

## WadSmoosh 1.4 — 26 December 2023
- Sigil II support, thanks to jdbrown
- Force graphical (larger) names in episode list
- Properly handle Ultimate Doom texture substitutions

## WadSmoosh 1.31 — 16 August 2023
- Add the "Ultra-Violence+" skill level from the Unity ports, which adds Fast
  Monsters and the multiplayer-only weapon spawns to Ultra Violence difficulty
  for additional challenge.
- Plutonia credits update thanks to Shockwave_S08: Dario and Milo Casali are
  credited individually for the levels they were each the primary author of,
  since more detailed credit information has come to light.

## WadSmoosh 1.3 — 03 November 2020
- Recognize the Unity-based official Doom port IWADs same as the BFG Edition
  IWADs. The recently released GZDoom 4.5 properly supports the widescreen title
  and intermission screen assets added to these IWADs back in September.
  - Please note that running any earlier version of GZDoom with a
    doom_complete.pk3 generated with these widescreen assets may produce visual
    errors.
  - Also note that GZDoom 4.5 includes its own optional pack of widescreen
    assets by Nash Muhandes in a file called game_widescreen_gfx.pk3, intended
    for free use without needing to own the Unity WADs. You don't need to do
    anything with WadSmoosh to use these new assets, just include that optional
    pk3 as you would any mod when loading GZDoom.
- Add support for smooshing the Unity IWADs as "addons", ripping only the
  widescreen assets but keeping everything else from the original IWADs (NIN
  secret in E4M1, etc). To use this feature rename your Unity port doom.wad and
  doom2.wad to doomu.wad and doom2u.wad, respectively, when you place them in
  source_wads/ alongside your original doom.wad and doom2.wad. If you only have
  the Unity IWADs, leave them with their original names and WadSmoosh will treat
  them as Ultimate Doom and Doom II, respectively.
  - Add same support for the widescreen assets in nerve.wad, tnt.wad, and
    plutonia.wad. Rename these to nerveu.wad, tntu.wad, and plutoniau.wad
    respectively.
- New widescreen title screen graphic.
- Add new par times for E1M8, E2M8, and E3M8 from the recent Unity port update.
- Bump ZScript version number required to 4.1.0 to reflect the built-in
  functions used. This requirement has been the case since the WadSmoosh 1.2
  release, this change just makes it give a more comprehensible error message.

## WadSmoosh 1.26 — 13 September 2020
- Fix issue caused by 1.25's "don't extract PNAMES and TEXTUREx lumps" change
  that broke MAP07 and Plutonia MAP30. After some investigation and technical
  advice, reverting to the previous behavior of extracting PNAMES and TEXTURE1.

## WadSmoosh 1.25 — 01 September 2020
- Ultimate Doom + SIGIL should use FLOOR7_2 as the screen border graphic, all
  other episodes should use GRNROCK.
- Fix REQUIEM.WAD SKY3 not appearing correctly; some subtle adjustments to
  Doom 2 sky detection logic.
- No longer necessary to extract TEXTURE1 and PNAMES lumps from doom2.wad.

## WadSmoosh 1.24 — 06 August 2020
- Fixed texture replacements in Final Doom not working after level transitions.
  (Case sensitivity issue with MapNames)
- Added clarification to readme about customizing Master Levels order.
- Xbox port secret levels now contribute to level count given at smoosh
  completion.

## WadSmoosh 1.23 — 04 August 2020
- Fixed incorrect finale music for TNT and Plutonia.

## WadSmoosh 1.22 — 01 August 2020
- No Rest For The Living maps 04-08 should use hell sky (RSKY3) as per recent
  change to the official Unity port.

## WadSmoosh 1.21 — 25 July 2020
- Safely clean up anything in pk3/ working subdirectory from any previous runs.
  Only remove files that WadSmoosh has placed there. This prevents any issues
  that could result from a previous run's files getting included into a new PK3.
- Added a note in the WadSmoosh Options menu about each compat option requiring
  a level restart.
- Include a new custom GENMIDI lump that replicates Doom II's OPL instrument
  sounds but better preserves the Doom1-specific guitar sound (specifically,
  General MIDI instrument #31, "Distortion Guitar") heard in tracks such as
  D_E1M1 and D_E1M8. If you are one of the very few people who feels strongly
  about this, simply delete the file GENMIDI.lmp from the "res/" subdirectory
  and re-run WadSmoosh, and you'll get the previous behavior.

## WadSmoosh 1.2 — 17 July 2020
- Fixed various issues with the ways certain user WADs defined custom skies for
  Doom 2 levels. New, simpler ZScript-based detection and substitution logic
  replaces the old ACS-based method.
- Properly detect SIGIL under any of its released names, eg SIGIL_V1_0,
  SIGIL_V1_1, SIGIL_V1_2, SIGIL_V1_21. Creates a copy in source_wads/ with the
  expected name of "sigil.wad".
- Fixed episode listing appearing in the smaller GZDoom built-in font instead of
  main Doom menu font. Thanks TwelveEyes.
- When playing a map with a Doom 1 style ExMx name, swap in alternate versions
  of BRNPOIS and NUKEPOIS that are the correct sizes, in case any user made
  levels depend on that difference.
- Changed the included graphics (eg menu title, episode names) from 32-bit to
  8-bit so they work correctly with palette mods.
- Windows EXE uses latest 32-bit Python 3.7.8.

## WadSmoosh 1.16 — 14 March 2020
- TNT Evilution: Fixed a linecode typo for Ty Halderman's name.
- Added SIGIL 1.2 par times.

## WadSmoosh 1.15 — 17 February 2020
- This release fixes a switch texture error in SW1STARG, used once each in TNT
  MAP15 and Plutonia MAP04. Before this fix those switches functioned, they just
  looked out of place if you knew what the vanilla IWADs looked like. 

## WadSmoosh 1.14 — 05 January 2020
- Correctly extract the new exit graphic in SIGIL 1.2
- Replaced the custom-made map author lumps with text data that uses GZDoom's
  semi-recently-added author name display functionality.

## WadSmoosh 1.13 — 04 August 2019
- Fixed MAP02 par time

## WadSmoosh 1.12 — 14 July 2019
- Fixed Plutonia's animated waterfall textures sometimes not animating.

## WadSmoosh 1.11 — 02 July 2019
- Master Levels: fixed incorrect text and music at end of episode (cluster
  number collision with Sigil)
- Master Levels: fixed skies for fistula and blacktwr
- Xbox secret levels: par times for sewers (2:30) and betray (2:00)
- Xbox secret levels: sewers exits to e1m2 instead of e1m1

## WadSmoosh 1.1 — 01 June 2019
- Full SIGIL support! Provide your own SIGIL.wad and (optionally)
  SIGIL_SHREDS.wad and it will be included in the episode list. Please note
  that the MP3 music in SIGIL_SHREDS.wad will add about 160MB to your PK3 IWAD.
- Fixed Python 2 support
- Added credits for SIGIL and omgifol python library
- Updated ENDOOM lump to mention Sigil
- On successful completion, log some information about the PK3 and wait
  for an Enter keypress before quitting (and thus closing the window, if
  you're not running from the command line).

## WadSmoosh 1.0 — 19 May 2019
- builds now have version numbers, let's call this 1.0
- added Theresa Chasar co-credit for E4M5, ATTACK.WAD and CANYON.WAD
- added map credit name lumps for Betray and Sewers (Xbox secret levels)
- full menu-based credits for all supported games thanks to Shockwave_S08
- small file size optimizations for PNG images
- better terminal output: announce wads found, episodes that will be in PK3,
  prompt for Y before continuing

## WadSmoosh — 07 May 2019
- Fixed Master Levels MAP21 (Bad Dream) credit image not appearing.
- Used PNGcrush to reduce size (25kb) of included graphic lumps.

## WadSmoosh — 05 May 2019
- Windows exe now uses Python 3.7.3
- "Xaser ordering" for Master Levels is now the default
- Small change to work a bit better with GZDoom4's recent localization efforts
- Map credit images for intermission screen

## WadSmoosh — 11 May 2018
- separate Final Doom intermission music

## WadSmoosh — 29 April 2018
- Fixed missing par times for Thy Flesh Consumed
- Don't show par times for E1M10 and MAP33
- Fixed incorrect music for E1M10
- If user provides BFG Edition Doom2.wad, use the level names from that
  ("IDFKA", "Keen") instead of the original names

## WadSmoosh Initial Release — 11 August 2016
</details>
