#include "..\script_component.hpp"
/*
 * Author: Stellarynn
 * Sets the currently worn armour's armour and passthrough values to the passed values
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Body Part <STRING>
 * 2: New armour and passthrough values <ARRAY OF NUMBER>
 *
 * Return Value:
 * Armour value, Passthrough value <ARRAY of NUMBER>
 *
 * Example:
 * "B_556x45_Ball" call ace_medical_damage_fnc_getAmmoData
 *
 * Public: No
 */

params ["_medic", "_patient", "_bodyPart", "_classname"];

([_patient, _bodyPart] call FUNC(getArmourData)) params ["_armour", "_passthrough"];

if (toLowerANSI _bodyPart isEqualTo "head" || toLowerANSI _bodyPart isEqualTo "face") then {
	private _helmet = headgear _patient;
	private _helmetConfig = configFile >> "CfgWeapons" >> _helmet;
	if (isNull _helmetConfig) then {
		LOG_1("Vest config for %1 is invalid",_helmet);
		[1, 1] // return
	} else {
		private _maxArmour = getNumber (_helmetConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _bodyPart >> "armor");
		private _maxPassthrough = getNumber (_helmetConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _bodyPart >> "passThrough");
		private _armourNew = (_armour + 20) min _maxarmour;
		private _passthroughNew = (_passthrough - 0.5) max _maxPassthrough;

		([_patient, _bodyPart,[_armourNew,_passthroughNew]] call FUNC(setArmourData));
	};
} else {
	private _vest = vest _patient;
	private _vestConfig = configFile >> "CfgWeapons" >> _vest;

	if (isNull _vestConfig) then {
		LOG_1("Vest config for %1 is invalid",_vest);
		[1, 1] // return
	} else {
		_configPart = "Chest";
		if (["leg", _bodyPart] call BIS_fnc_inString) then {
			_configPart = "Legs";
		} else {
			if (["arm", _bodyPart] call BIS_fnc_inString) then {
				_configPart = "Arms";
			};
		};
		private _maxArmour = getNumber (_vestConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _configPart >> "armor");
		private _maxPassthrough = getNumber (_vestConfig >> "ItemInfo" >> "HitpointsProtectionInfo" >> _configPart >> "passThrough");
		private _armourNew = (_armour + 20) min _maxarmour;
		private _passthroughNew = (_passthrough - 0.5) max _maxPassthrough;

		([_patient, _bodyPart,[_armourNew,_passthroughNew]] call FUNC(setArmourData));
	};
};
