#include "..\script_component.hpp"
/*
 * Author: Stellarynn
 * Returns base armour and passthrough values from the armour config, or the modified armour values if they've been changed 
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

// OKAY how do I change this to allow me to pull values from somewhere else?
// One option is that I put the variable *on* the armour piece if that's possible
// 	- Helmets and vests are both weapons so I'm not sure if this is actually something I can do 
//	- Step one is to check though
//	- Not really possible since there's no way to get a vest or helmet as an object
// Option two is that I just GVAR it on the unit
//	- Need to add a way to check for a new vest applied
//	- Wait no the vest name should handle that...
// 	- I'll just need a reset in the case of dying or going into the arsenal
//	- Which should just need to be two EH's that run resetArmourData.sqf
//	- This function shouldn't handle the setting 
//	- Make setArmourData.sqf to actually leverage the hashmap 


params ["_unit", "_bodyPart"];

if (toLowerANSI _bodyPart isEqualTo "head" || toLowerANSI _bodyPart isEqualTo "face") then {
	private _helmet = headgear _unit;

	GVAR(armourCache) getOrDefaultCall [toLowerANSI (_helmet+"-"+_bodyPart), {
		TRACE_1("Cache miss",_helmet);
		private _helmetConfig = configFile >> "CfgWeapons" >> _helmet;

		if (isNull _helmetConfig) then {
			LOG_1("Helmet config for %1 is invalid",_helmet);
			[1, 1] // return
		} else {
			private _armour = getNumber (_helmetConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _bodyPart >> "armor");
			private _passthrough = getNumber (_helmetConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _bodyPart >> "passThrough");
			[_armour, _passthrough] // return
		};
	}, true]
} else {
	_configPart = "Chest";
	if (["leg", _bodyPart] call BIS_fnc_inString) then {
		_configPart = "Legs";
	} else {
		if (["arm", _bodyPart] call BIS_fnc_inString) then {
			_configPart = "Arms";
		};
	};

	private _vest = vest _unit;

	GVAR(armourCache) getOrDefaultCall [toLowerANSI (_vest+"-"+_bodyPart), {
		TRACE_1("Cache miss",_vest);
		private _vestConfig = configFile >> "CfgWeapons" >> _vest;

		if (isNull _vestConfig) then {
			LOG_1("Vest config for %1 is invalid",_vest);
			[1, 1] // return
		} else {
			private _armour = getNumber (_vestConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _configPart >> "armor");
			private _passthrough = getNumber (_vestConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _configPart >> "passThrough");
			[_armour, _passthrough] // return
		};
	}, true]
};

