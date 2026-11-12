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

class KickDmDemon : Demon
{
	Default
	{
		SeeSound "kickdm/demon/sight";
		AttackSound "kickdm/demon/melee";
		PainSound "kickdm/demon/pain";
		DeathSound "kickdm/demon/death";
		ActiveSound "kickdm/demon/active";
	}
	States
	{
	Spawn:
		KARG AB 10 A_Look;
		Loop;
	See:
		KARG AABBCCDD 2 Fast A_Chase;
		Loop;
	Melee:
		KARG EF 8 Fast A_FaceTarget;
		KARG G 8 Fast A_SargAttack;
		Goto See;
	Pain:
		KARG H 2 Fast;
		KARG H 2 Fast A_Pain;
		Goto See;
	Death:
		KARG I 8;
		KARG J 8 A_Scream;
		KARG K 4;
		KARG L 4 A_NoBlocking;
		KARG M 4;
		KARG N -1;
		Stop;
	Raise:
		KARG N 5;
		KARG MLKJI 5;
		Goto See;
	}
}

class KickDmSpectre : KickDmDemon
{
	Default
	{
		+SHADOW
		RenderStyle "OptFuzzy";
		Alpha 0.5;
		SeeSound "kickdm/demon/sight";
		AttackSound "kickdm/demon/melee";
		PainSound "kickdm/demon/pain";
		DeathSound "kickdm/demon/death";
		ActiveSound "kickdm/demon/active";
		Obituary "$OB_SPECTREHIT";
		Tag "$FN_SPECTRE";
	}
}
