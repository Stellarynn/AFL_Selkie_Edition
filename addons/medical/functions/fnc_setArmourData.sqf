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

params ["_unit", "_bodyPart", "_values"];

if (toLowerANSI _bodyPart isEqualTo "head" || toLowerANSI _bodyPart isEqualTo "face") then {

	private _helmet = headgear _unit;
	GVAR(armourCache) set [toLowerANSI _helmet+"-"+_bodypart,_values];

} else {

	/* if (["leg", _bodyPart] call BIS_fnc_inString) then {
		_bodyPart = "Legs";
	} else {
		if (["arm", _bodyPart] call BIS_fnc_inString) then {
			_bodyPart = "Arms";
		} else {
			_bodyPart = "Chest";
		};
	}; */

	private _vest = vest _unit;
	GVAR(armourCache) set [toLowerANSI (_vest+"-"+_bodyPart),_values];
};
