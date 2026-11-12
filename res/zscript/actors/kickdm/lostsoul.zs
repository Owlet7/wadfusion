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

class KickDmLostSoul : LostSoul
{
	Default
	{
		PainSound "kickdm/skull/pain";
		DeathSound "kickdm/skull/death";
		ActiveSound "kickdm/skull/active";
	}
	States
	{
	Spawn:
		KAUL AB 10 Bright A_Look;
		Loop;
	See:
		KAUL AB 6 Bright A_Chase;
		Loop;
	Missile:
		KAUL C 10 Bright A_FaceTarget;
		KAUL D 4 Bright A_SkullAttack;
		KAUL CD 4 Bright;
		Goto Missile+2;
	Pain:
		KAUL E 3 Bright;
		KAUL E 3 Bright A_Pain;
		Goto See;
	Death:
		KAUL F 6 Bright;
		KAUL G 6 Bright A_Scream;
		KAUL H 6 Bright;
		KAUL I 6 Bright A_NoBlocking;
		KAUL J 6;
		KAUL K 6;
		Stop;
	}
}

class KickDmBetaSkull : KickDmLostSoul
{
	States
	{
	Spawn:
		KAUL A 10 A_Look;
		Loop;
	See:
		KAUL BCDA 5 A_Chase;
		Loop;
	Missile:
		KAUL E 4 A_FaceTarget;
		KAUL F 5 A_BetaSkullAttack;
		KAUL F 4;
		Goto See;
	Pain:
		KAUL G 4;
		KAUL H 2 A_Pain;
		Goto See;
		KAUL I 4;
		Goto See;
	Death:
		KAUL JKLM 5;
		KAUL N 5 A_Scream;
		KAUL O 5;
		KAUL P 5 A_Fall;
		KAUL Q 5 A_Stop;
		Wait;
	}
}
