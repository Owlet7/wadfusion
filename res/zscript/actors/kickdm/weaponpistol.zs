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

class KickDmPistol : Pistol
{
	Default
	{
		Weapon.SlotNumber 2;
		Weapon.SlotPriority 0;
		+WEAPON.CHEATNOTWEAPON;
	}
	States
	{
	Ready:
		KASG A 1 A_WeaponReady;
		Loop;
	Deselect:
		KASG A 1 A_Lower;
		Loop;
	Select:
		KASG A 1 A_Raise;
		Loop;
	Fire:
		KASG A 4;
		KASG B 6 A_FirePistol;
		KASG C 4;
		KASG B 5 A_ReFire;
		Goto Ready;
	Flash:
		KASF A 7 Bright A_Light1;
		Goto LightDone;
		KASF A 7 Bright A_Light1;
		Goto LightDone;
 	Spawn:
		PIST A -1;
		Stop;
	}
}
