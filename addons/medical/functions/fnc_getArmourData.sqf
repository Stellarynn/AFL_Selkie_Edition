#include "..\script_component.hpp"
/*
 * Author: Stellarynn
 * Returns base damage value, penetration factor, and expected muzzle velocity of a given round, either from a cache or by reading the ammo config.
 *
 * Arguments:
 * 0: Ammo <STRING>
 *
 * Return Value:
 * Base damage value, penetration factor, muzzle velocity <ARRAY of NUMBER>
 *
 * Example:
 * "B_556x45_Ball" call ace_medical_damage_fnc_getAmmoData
 *
 * Public: No
 */

params ["_unit", "_bodyPart"];

if (toLowerANSI _bodyPart isEqualTo "head" || toLowerANSI _bodyPart isEqualTo "face") then {
	private _helmet = headgear _unit;

	GVAR(armourCache) getOrDefaultCall [toLowerANSI _helmet, {
		TRACE_1("Cache miss",_helmet);
		private _helmetConfig = configFile >> "CfgWeapons" >> _helmet;

		if (isNull _helmetConfig) then {
			LOG_1("Helmet config for %1 is invalid",_helmet);
			[1, 1] // return
		} else {
			private _armour = getNumber (_helmetConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _bodyPart >> "armor");
			private _passthrough = getNumber (_helmetConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _bodyPart >> "passThrough");\
			[_armour, _passthrough] // return
		};
	}, true]
} else {

	if (["leg", _bodyPart] call BIS_fnc_inString) then {
		_bodyPart = "Legs";
	} else {
		if (["arm", _bodyPart] call BIS_fnc_inString) then {
			_bodyPart = "Arms";
		} else {
			_bodyPart = "Chest";
		};
	};

	private _vest = vest _unit;

	GVAR(armourCache) getOrDefaultCall [toLowerANSI (_vest+_bodyPart), {
		TRACE_1("Cache miss",_vest);
		private _vestConfig = configFile >> "CfgWeapons" >> _vest;\

		if (isNull _vestConfig) then {
			LOG_1("Vest config for %1 is invalid",_vest);
			[1, 1] // return
		} else {
			private _armour = getNumber (_vestConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _bodyPart >> "armor");
			private _passthrough = getNumber (_vestConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _bodyPart >> "passThrough");\
			[_armour, _passthrough] // return
		};
	}, true]
};

