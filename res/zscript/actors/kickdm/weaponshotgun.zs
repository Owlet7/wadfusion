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

class KickDmShotgun : Shotgun
{
	Default
	{
		Weapon.SlotNumber 3;
		Weapon.SlotPriority 0;
		+WEAPON.CHEATNOTWEAPON;
	}
	States
	{
	Ready:
		KATG A 1 A_WeaponReady;
		Loop;
	Deselect:
		KATG A 1 A_Lower;
		Loop;
	Select:
		KATG A 1 A_Raise;
		Loop;
	Fire:
		KATG A 3;
		KATG A 7 A_FireShotgun;
		KATG BC 5;
		KATG D 4;
		KATG CB 5;
		KATG A 3;
		KATG A 7 A_ReFire;
		Goto Ready;
	Flash:
		KATF A 4 Bright A_Light1;
		KATF B 3 Bright A_Light2;
		Goto LightDone;
	Spawn:
		KAOT A -1;
		Stop;
	}
}
