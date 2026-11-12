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

class KickDmPlasmaRifle : PlasmaRifle
{
	Default
	{
		Weapon.SlotNumber 6;
		Weapon.SlotPriority 0.5;
		+WEAPON.CHEATNOTWEAPON;
	}
	States
	{
	Ready:
		KALG A 1 A_WeaponReady;
		Loop;
	Deselect:
		KALG A 1 A_Lower;
		Loop;
	Select:
		KALG A 1 A_Raise;
		Loop;
	Fire:
		KALG A 3 A_FirePlasmaKickDm;
		KALG B 20 A_ReFire;
		Goto Ready;
	Flash:
		KALF A 4 Bright A_Light1;
		Goto LightDone;
		KALF B 4 Bright A_Light1;
		Goto LightDone;
	Spawn:
		KAAS A -1;
		Stop;
	}
	
	action void A_FirePlasmaKickDm()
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
			
			State flash = weap.FindState('Flash');
			if (flash != null)
			{
				player.SetSafeFlash(weap, flash, random[FirePlasma](0, 1));
			}
		}
		
		SpawnPlayerMissile ("KickDmPlasmaBall");
	}
}

class KickDmPlasmaBall : PlasmaBall
{
	Default
	{
		DeathSound "kickdm/weapons/plasmax";
	}
	States
	{
	Spawn:
		KASS AB 6 Bright;
		Loop;
	Death:
		KASS ABCDE 4 Bright;
		Stop;
	}
}
