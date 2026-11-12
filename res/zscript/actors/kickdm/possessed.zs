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

class KickDmShotgunGuy : ShotgunGuy
{
	Default
	{
		SeeSound "kickdm/shotguy/sight";
		PainSound "kickdm/shotguy/pain";
		DeathSound "kickdm/shotguy/death";
		ActiveSound "kickdm/shotguy/active";
		DropItem "KickDmShotgun";
	}
	States
	{
	Spawn:
		KAOS AB 10 A_Look;
		Loop;
	See:
		KAOS AABBCCDD 3 A_Chase;
		Loop;
	Missile:
		KAOS E 10 A_FaceTarget;
		KAOS F 10 Bright A_SposAttackUseAtkSound;
		KAOS E 10;
		Goto See;
	Pain:
		KAOS G 3;
		KAOS G 3 A_Pain;
		Goto See;
	Death:
		KAOS H 5;
		KAOS I 5 A_Scream;
		KAOS J 5 A_NoBlocking;
		KAOS K 5;
		KAOS L -1;
		Stop;
	XDeath:
		KAOS M 5;
		KAOS N 5 A_XScream;
		KAOS O 5 A_NoBlocking;
		KAOS PQRST 5;
		KAOS U -1;
		Stop;
	Raise:
		KAOS L 5;
		KAOS KJIH 5;
		Goto See;
	}
}
