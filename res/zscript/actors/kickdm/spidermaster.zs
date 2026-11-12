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

class KickDmSpiderMastermind : SpiderMastermind
{
	Default
	{
		PainSound "kickdm/spider/pain";
		ActiveSound "kickdm/spider/active";
	}
	States
	{
	Spawn:
		KAID AB 10 A_Look;
		Loop;
	See:
		KAID A 3 A_Metal;
		KAID ABB 3 A_Chase;
		KAID C 3 A_Metal;
		KAID CDD 3 A_Chase;
		KAID E 3 A_Metal;
		KAID EFF 3 A_Chase;
		Loop;
	Missile:
		KAID A 20 Bright A_FaceTarget;
		KAID G 4 Bright A_SPosAttackUseAtkSound;
		KAID H 4 Bright A_SposAttackUseAtkSound;
		KAID H 1 Bright A_SpidRefire;
		Goto Missile+1;
	Pain:
		KAID I 3;
		KAID I 3 A_Pain;
		Goto See;
	Death:
		KAID J 20 A_Scream;
		KAID K 10 A_NoBlocking;
		KAID LMNOPQR 10;
		KAID S 30;
		KAID S -1 A_BossDeath;
		Stop;
	}
}
