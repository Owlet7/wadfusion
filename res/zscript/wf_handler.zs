//-----------------------------------------------------------------------------
//
// Copyright 2024-2026 Owlet VII
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program.  If not, see http://www.gnu.org/licenses/
//
//-----------------------------------------------------------------------------
//

class WadFusionHandler : EventHandler
{
	override void WorldLoaded(WorldEvent e)
	{
		int texSwapAll = CVar.FindCVar("wf_compat_texswap_all").GetInt();
		
		// wf_tex_swap.zs
		// replace conflicting textures based on which map is loaded
		if ( CVar.FindCVar("wf_compat_texswap_d1").GetBool() && texSwapAll <= 0 )
			DoDoom1TextureReplacements();
		if ( CVar.FindCVar("wf_compat_texswap_fd").GetBool() && texSwapAll <= 0 )
			DoFinalDoomTextureReplacements();
		if ( CVar.FindCVar("wf_compat_texswap_id1").GetBool() && texSwapAll <= 0 )
			DoId1TextureReplacements();
		if ( CVar.FindCVar("wf_compat_texswap_ml").GetBool() && texSwapAll <= 0 )
			DoMasterLevelsTextureReplacements();
		if ( CVar.FindCVar("wf_map_kickdm_sbt").GetBool() ) // "sbt" stands for "sounds, billboards, and textures"
		{
			if ( CVar.FindCVar("wf_compat_texswap_kickdm").GetBool() && texSwapAll <= 0 )
				DoKickDmTextureReplacements();
		}
		
		// temporary fix for the exit sector sky in the kex version of map20
		// should be removed when gzdoom adds support for skydefs
		if ( CVar.FindCVar("wf_compat_mapfixes").GetBool() )
		{
			string mapName = Level.MapName.MakeLower();
			if ( mapName == "map20" )
				Level.ReplaceTextures("F_RSKY3", "F_SKY1", TexMan.NOT_WALL);
		}
		
		// wf_tex_swap_all.zs
		// force texture replacement on all levels
		// this feature mostly exists for compatibility with doom 1 and final doom mods
		// these disable the regular texture replacements
		// each texture replacement can be toggled individually, in case a mod needs to replace some of them
		switch ( texSwapAll )
		{
			case 1:  DoTextureReplacementsAllDoom1();      break;
			case 2:  DoTextureReplacementsAllTnt();        break;
			case 3:  DoTextureReplacementsAllPlutonia();   break;
			case 4:  DoTextureReplacementsAllId1();        break;
			case 5:  DoTextureReplacementsAllMlKlie();     break;
			case 6:  DoTextureReplacementsAllMlAnderson(); break;
			case 7:  DoTextureReplacementsAllMlFlynn();    break;
			case 8:  DoTextureReplacementsAllMlrMines();   break;
			case 9:  DoTextureReplacementsAllMlrAnomaly(); break;
			case 10: DoTextureReplacementsAllMlrFarside(); break;
			case 11: DoTextureReplacementsAllMlrTrouble(); break;
			case 12: DoTextureReplacementsAllMlrUdtwid();  break;
			case 13: DoTextureReplacementsAllKickDM1();    break;
			case 14: DoTextureReplacementsAllKickDM2();    break;
		}
		
		if ( CVar.FindCVar("wf_compat_changemusic").GetBool() )
		{
			// wf_music_sigil.zs
			// Sigil's map music should be left undefined in MAPINFO,
			// that way the music playback gets initiated by the script,
			// without potentially playing the wrong music for one tick
			PlaySigilMusic();
		}
	}
	
	override void WorldUnloaded(WorldEvent e)
	{
		if ( CVar.FindCVar("wf_compat_changemusic").GetBool() )
		{
			// wf_music_sigil.zs
			// Sigil's InterMusic should be defined as something invalid in MAPINFO,
			// that way the music playback gets initiated by the script
			// when the map unloads and enters the intermission screen,
			// without potentially playing the wrong music for one tick
			PlaySigilInterMusic();
		}
	}
	
	override void WorldTick()
	{
		if ( CVar.FindCVar("wf_compat_nextmap").GetBool() )
		{
			// replace e1m8 or e1m4 with the maps that Romero authored
			// as a warm-up exercise for the cancelled game Blackroom
			DoBlackroomMapReplacements();
			
			// wf_masterlevels.zs
			// add the reject levels to the master levels mapset
			AddMasterLevelsRejects();
		}
	}
	
	override void CheckReplacement (ReplaceEvent e)
	{
		string mapPrefix = Level.MapName.Left(3).MakeLower();
		
		// increase the spiderdemon's health from 3000 to 9000 in Sigil 2
		int sigil2SpiderBoss = CVar.FindCVar("wf_compat_sigil2spiderboss").GetInt();
		if ( ( sigil2SpiderBoss == 1 && mapPrefix == "e6m" ) || sigil2SpiderBoss >= 2 )
			DoSigil2SpiderBossBuff(e);
		
		// replace plasmarifle and bfg9000 with incinerator and calamity blade, respectively
		int id24WeapSwap = CVar.FindCVar("wf_compat_id24_weapons").GetInt();
		if ( ( id24WeapSwap == 1 && mapPrefix == "lr_" ) || id24WeapSwap >= 2 )
			DoId24WeaponReplacements(e);
		
		// replace actors with kickdm versions
		let kickDmSbt = CVar.FindCVar("wf_map_kickdm_sbt").GetBool();
		let kickDmActors = CVar.FindCVar("wf_compat_kickdm_actors").GetInt();
		if ( ( mapPrefix == "ka_" && kickDmSbt && kickDmActors == 1 ) || kickDmActors >= 2 )
			DoKickDmActorReplacements(e);
	}
	
	override void WorldThingSpawned(WorldEvent e)
	{
		// override gzdoom's transparency render style for id24 actors
		if ( CVar.FindCVar("wf_id24trans").GetBool() )
			DoId24ActorTransparency(e);
		
		// replace some actor sounds and inventory icons with kickdm versions
		string mapName = Level.MapName.MakeLower();
		string mapPrefix = mapName.Left(3).MakeLower();
		let kickDmSbt = CVar.FindCVar("wf_map_kickdm_sbt").GetBool();
		let kickDmActors = CVar.FindCVar("wf_compat_kickdm_actors").GetInt();
		if ( ( ( mapPrefix == "ka_" || mapName == "wf_newgame_kickdm" ) && kickDmSbt && kickDmActors == 1 ) || kickDmActors >= 2 )
			DoKickDmActorModifications(e);
		
		// don't count spawned enemies e.g. icon of sin summons
		if ( CVar.FindCVar("wf_compat_killcountfix").GetBool() )
		{
			if ( Level.MapTime > 0 )
				RevertKillCounter(e);
		}
	}
	
	override void WorldThingRevived(WorldEvent e)
	{
		// don't count revived enemies
		if ( CVar.FindCVar("wf_compat_killcountfix").GetBool() )
			RevertKillCounter(e);
	}
	
	void DoKickDmActorReplacements(ReplaceEvent e)
	{
		if ( e.Replacee is "BulletPuff" )
			e.Replacement = "KickDmBulletPuff";
		
		string mapPrefix = Level.MapName.Left(3).MakeLower();
		int sigil2SpiderBoss = CVar.FindCVar("wf_compat_sigil2spiderboss").GetInt();
		bool doSigil2SpiderBossReplacement = ( sigil2SpiderBoss == 1 && mapPrefix == "e6m" ) || sigil2SpiderBoss >= 2;
		
		if ( Level.MapTime == 0 )
		{
			name actorsArray[] =
			{
				"TechLamp",
				"Column",
				"TechPillar",
				
				"ArmorBonus",
				"HealthBonus",
				"Stimpack",
				"Medikit",
				"Soulsphere",
				"Berserk",
				
				"BlueCard",
				"YellowCard",
				"RedCard",
				
				"Clip",
				"ClipBox",
				"Shell",
				"ShellBox",
				"RocketAmmo",
				"RocketBox",
				"Cell",
				"CellPack",
				
				"Pistol",
				"Shotgun",
				"Chaingun",
				"RocketLauncher",
				"PlasmaRifle",
				
				"ShotgunGuy",
				"DoomImp",
				"Demon",
				"Spectre",
				"LostSoul",
				"BetaSkull",
				doSigil2SpiderBossReplacement ? "SpiderMastermindSigil2" : "SpiderMastermind"
			};
			
			for ( int i = 0; i < actorsArray.Size(); i++ )
			{
				if ( e.Replacee is actorsArray[i] )
					e.Replacement = "KickDm"..actorsArray[i];
			}
		}
	}
	
	void DoKickDmActorModifications(WorldEvent e)
	{
		// replace bfg explosion sound
		if ( BFGBall(e.Thing) != null )
			BFGBall(e.Thing).DeathSound = "kickdm/weapons/bfgx";
		
		// replace player death sound
		if ( DoomPlayer(e.Thing) != null )
			DoomPlayer(e.Thing).DeathSound = "kickdm/player/death";
		
		// replace inventory icons
		if ( ArmorBonus(e.Thing) != null )
			ArmorBonus(e.Thing).Icon = TexMan.CheckForTexture("KAN2A0");
		
		if ( Clip(e.Thing) != null )
			Clip(e.Thing).Icon = TexMan.CheckForTexture("KAIPA0");
		
		if ( Shell(e.Thing) != null )
			Shell(e.Thing).Icon = TexMan.CheckForTexture("KAELA0");
		
		if ( RocketAmmo(e.Thing) != null )
			RocketAmmo(e.Thing).Icon = TexMan.CheckForTexture("KACKA0");
		
		if ( Cell(e.Thing) != null )
			Cell(e.Thing).Icon = TexMan.CheckForTexture("KALLA0");
	}
	
	void DoId24ActorTransparency(WorldEvent e)
	{
		if ( ID24IncineratorFlame(e.Thing) != null )
		{
			ID24IncineratorFlame(e.Thing).A_SetRenderStyle(0.5, STYLE_Translucent);
			ID24IncineratorFlame(e.Thing).bZDOOMTRANS = false;
		}
		if ( ID24IncineratorProjectile(e.Thing) != null )
		{
			ID24IncineratorProjectile(e.Thing).A_SetRenderStyle(0.5, STYLE_Translucent);
			ID24IncineratorProjectile(e.Thing).bZDOOMTRANS = false;
		}
		if ( ID24GhoulBall(e.Thing) != null )
		{
			ID24GhoulBall(e.Thing).A_SetRenderStyle(0.5, STYLE_Translucent);
			ID24GhoulBall(e.Thing).bZDOOMTRANS = false;
		}
		if ( ID24VassagoFlame(e.Thing) != null )
		{
			ID24VassagoFlame(e.Thing).A_SetRenderStyle(0.5, STYLE_Translucent);
			ID24VassagoFlame(e.Thing).bZDOOMTRANS = false;
		}
	}
	
	void DoSigil2SpiderBossBuff(ReplaceEvent e)
	{
		if ( Level.MapTime == 0 )
		{
			if ( e.Replacee is "SpiderMastermind" )
				e.Replacement = "SpiderMastermindSigil2";
			
			if ( e.Replacee is "KickDmSpiderMastermind" )
				e.Replacement = "KickDmSpiderMastermindSigil2";
		}
	}
	
	void DoId24WeaponReplacements(ReplaceEvent e)
	{
		if ( Level.MapTime == 0 )
		{
			if ( e.Replacee is "PlasmaRifle" )
				e.Replacement = "ID24Incinerator";
			
			if ( e.Replacee is "BFG9000" )
				e.Replacement = "ID24CalamityBlade";
			
			if ( e.Replacee is "Cell" )
				e.Replacement = "ID24Fuel";
			
			if ( e.Replacee is "CellPack" )
				e.Replacement = "ID24FuelTank";
		}
	}
	
	void DoBlackroomMapReplacements()
	{
		string mapName = Level.MapName.MakeLower();
		if ( mapName == "e1m7" )
		{
			if ( CVar.FindCVar("wf_map_e1m8b").GetBool() )
				Level.NextMap = "e1m8b";
			else
				Level.NextMap = "e1m8";
		}
		if ( mapName == "e1m3" || mapName == "e1m9" )
		{
			if ( CVar.FindCVar("wf_map_e1m4b").GetBool() )
				Level.NextMap = "e1m4b";
			else
				Level.NextMap = "e1m4";
		}
	}
	
	void RevertKillCounter(WorldEvent e)
	{
		if ( e.Thing && e.Thing.bCountKill )
			e.Thing.ClearCounters();
	}
}
