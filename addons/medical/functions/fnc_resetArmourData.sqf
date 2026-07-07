#include "..\script_component.hpp"
/*
 * Author: Stellarynn
 * Resets armour to base armour and passthrough values from the armour config
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Body Part <STRING>
 *
 * Return Value:
 * Armour value, Passthrough value <ARRAY of NUMBER>
 *
 * Example:
 * "B_556x45_Ball" call ace_medical_damage_fnc_getAmmoData
 *
 * Public: No
 */

{
	private _gear = _x splitString "-";
	private _config = configFile >> "CfgWeapons" >> _gear select 0;
	_configPart = "Chest";
	if (["leg", _gear select 1] call BIS_fnc_inString) then {
		_configPart = "Legs";
	} else {
		if (["arm", _gear select 1] call BIS_fnc_inString) then {
			_configPart = "Arms";
		};
	};
	private _armour = getNumber (_config >> "ItemInfo" >> "HitpointsProtectionInfo" >> _configPart >> "armor");
	private _passthrough = getNumber (_config >> "ItemInfo" >> "HitpointsProtectionInfo" >> _configPart >> "passThrough");
	GVAR(armourCache) set [toLowerANSI _x,[_armour,_passthrough]];
	
} forEach GVAR(armourCache);

