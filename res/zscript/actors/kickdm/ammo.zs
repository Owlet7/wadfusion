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

class KickDmClip : Clip
{
	States
	{
	Spawn:
		KAIP A -1;
		Stop;
	}
}

class KickDmClipBox : ClipBox
{
	States
	{
	Spawn:
		KAMO A -1;
		Stop;
	}
}

class KickDmShell : Shell
{
	States
	{
	Spawn:
		KAEL A -1;
		Stop;
	}
}

class KickDmShellBox : ShellBox
{
	States
	{
	Spawn:
		KAOX A -1;
		Stop;
	}
}

class KickDmRocketAmmo : RocketAmmo
{
	States
	{
	Spawn:
		KACK A -1;
		Stop;
	}
}

class KickDmRocketBox : RocketBox
{
	States
	{
	Spawn:
		KAOK A -1;
		Stop;
	}
}

class KickDmCell : Cell
{
	States
	{
	Spawn:
		KALL A -1;
		Stop;
	}
}

class KickDmCellPack : CellPack
{
	States
	{
	Spawn:
		KALP A -1;
		Stop;
	}
}
