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

class KickDmDoomImp : DoomImp
{
	Default
	{
		SeeSound "kickdm/imp/sight";
		PainSound "kickdm/imp/pain";
		DeathSound "kickdm/imp/death";
		ActiveSound "kickdm/imp/active";
	}
	States
	{
	Spawn:
		KAOO AB 10 A_Look;
		Loop;
	See:
		KAOO AABBCCDD 3 A_Chase;
		Loop;
	Melee:
	Missile:
		KAOO EF 8 A_FaceTarget;
		KAOO G 6 A_TroopAttackKickDm;
		Goto See;
	Pain:
		KAOO H 2;
		KAOO H 2 A_Pain;
		Goto See;
	Death:
		KAOO I 8;
		KAOO J 8 A_Scream;
		KAOO K 6;
		KAOO L 6 A_NoBlocking;
		KAOO M -1;
		Stop;
	XDeath:
		KAOO N 5;
		KAOO O 5 A_XScream;
		KAOO P 5;
		KAOO Q 5 A_NoBlocking;
		KAOO RST 5;
		KAOO U -1;
		Stop;
	Raise:
		KAOO ML 8;
		KAOO KJI 6;
		Goto See;
	}
	
	void A_TroopAttackKickDm()
	{
		let targ = target;
		if (targ)
		{
			if (CheckMeleeRange())
			{
				int damage = random[pr_troopattack](1, 8) * 3;
				A_StartSound ("kickdm/imp/melee", CHAN_WEAPON);
				int newdam = targ.DamageMobj (self, self, damage, "Melee");
				targ.TraceBleed (newdam > 0 ? newdam : damage, self);
			}
			else
			{
				// launch a missile
				SpawnMissile (targ, "KickDmDoomImpBall");
			}
		}
	}
}

class KickDmDoomImpBall : DoomImpBall
{
	Default
	{
		SeeSound "kickdm/imp/attack";
		DeathSound "kickdm/imp/shotx";
	}
	States
	{
	Spawn:
		KAL1 AB 4 BRIGHT;
		Loop;
	Death:
		KAL1 CDE 6 BRIGHT;
		Stop;
	}
}
