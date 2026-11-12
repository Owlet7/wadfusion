//-----------------------------------------------------------------------------
//
// Copyright 1993-2023 id Software, Randy Heit, Christoph Oelckers et.al.
// Copyright 2026 Owlet VII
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

class KickDmRocketLauncher : RocketLauncher
{
	Default
	{
		Weapon.SlotNumber 5;
		Weapon.SlotPriority 0;
		+WEAPON.CHEATNOTWEAPON;
	}
	States
	{
	Ready:
		KAMG A 1 A_WeaponReady;
		Loop;
	Deselect:
		KAMG A 1 A_Lower;
		Loop;
	Select:
		KAMG A 1 A_Raise;
		Loop;
	Fire:
		KAMG B 8 A_GunFlash;
		KAMG B 12 A_FireMissileKickDm;
		KAMG B 0 A_ReFire;
		Goto Ready;
	Flash:
		KAMF A 3 Bright A_Light1;
		KAMF B 4 Bright;
		KAMF CD 4 Bright A_Light2;
		Goto LightDone;
	Spawn:
		KAUN A -1;
		Stop;
	}
	
	action void A_FireMissileKickDm()
	{
		if (player == null)
		{
			return;
		}
		Weapon weap = player.ReadyWeapon;
		if (weap != null && invoker == weap && stateinfo != null && stateinfo.mStateType == STATE_Psprite)
		{
			if (!weap.DepleteAmmo (weap.bAltFire, true))
				return;
		}
		
		SpawnPlayerMissile ("KickDmRocket");
	}
}

class KickDmRocket : Rocket
{
	Default
	{
		SeeSound "kickdm/weapons/rocklf";
	}
	States
	{
	Spawn:
		KASL A 1 Bright;
		Loop;
	Death:
		KASL B 8 Bright A_Explode;
		KASL C 6 Bright;
		KASL D 4 Bright;
		Stop;
	BrainExplode:
		KASL BC 10 Bright;
		KASL D 10 A_BrainExplode;
		Stop;
	}
}
