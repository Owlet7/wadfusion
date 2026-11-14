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

class KickDmSoulsphere : Soulsphere
{
	States
	{
	Spawn:
		KAOL ABCDCB 6 Bright;
		Loop;
	}
}

class KickDmBerserkSpriteCacher : Actor abstract
{
	States
	{
	Cache:
		KATR A 0;
		Stop;
	}
}

class KickDmBerserk : Berserk
{
	override void BeginPlay()
	{
		Super.BeginPlay();
		sprite = GetSpriteIndex(Wads.CheckNumforName("KATRA0", Wads.NS_SPRITES) != -1 ? "KATR" : "PSTR");
	}
	States
	{
	Pickup:
		TNT1 A 0 A_GiveInventory("PowerStrength");
		TNT1 A 0 HealThing(100, 0);
		TNT1 A 0 A_SelectWeapon("KickDmFist");
		Stop;
	}
}
