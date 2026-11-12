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

class KickDmBlueCard : CustomInventory
{
	Default
	{
		Radius 20;
		Height 16;
		+NOTDMATCH;
		Inventory.Pickupmessage "$GOTBLUECARD";
		Tag "$TAG_BLUECARD";
	}
	States
	{
	Spawn:
		KABY A 10;
		KABY B 10 Bright;
		Loop;
    Pickup:
        TNT1 A 0 A_GiveInventory("BlueCard");
        Stop;
    }
}

class KickDmYellowCard : CustomInventory
{
	Default
	{
		Radius 20;
		Height 16;
		+NOTDMATCH;
		Inventory.Pickupmessage "$GOTYELWCARD";
		Tag "$TAG_YELLOWCARD";
	}
	States
	{
	Spawn:
		KAYY A 10;
		KAYY B 10 Bright;
		Loop;
    Pickup:
        TNT1 A 0 A_GiveInventory("YellowCard");
        Stop;
    }
}

class KickDmRedCard : CustomInventory
{
	Default
	{
		Radius 20;
		Height 16;
		+NOTDMATCH;
		Inventory.Pickupmessage "$GOTREDCARD";
		Tag "$TAG_REDCARD";
	}
	States
	{
	Spawn:
		KARY A 10;
		KARY B 10 Bright;
		Loop;
    Pickup:
        TNT1 A 0 A_GiveInventory("RedCard");
        Stop;
	}
}
