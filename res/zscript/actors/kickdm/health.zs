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

class KickDmHealthBonus : HealthBonus
{
	States
	{
	Spawn:
		KAN1 ABCDCB 6;
		Loop;
	}
}

class KickDmStimpack : Stimpack
{
	States
	{
	Spawn:
		KAIM A -1;
		Stop;
	}
}

class KickDmMedikit : Medikit
{
	States
	{
	Spawn:
		KADI A -1;
		Stop;
	}
}
