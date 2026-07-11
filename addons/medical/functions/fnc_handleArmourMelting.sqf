#include "..\script_component.hpp"
/*
 * Author: Stellarynn
 * Custom wounds handler for plasma hits, in order to cause damage to armour plates 
 *
 * Arguments:
 * 0: Unit that was hit <OBJECT>
 * 1: Damage done to each body part <ARRAY>
 *    0: Engine damage <NUMBER>
 *    1: Body part <STRING>
 *    2: Real damage <NUMBER>
 * 2: Type of the damage done <STRING>
 * 3: Ammo <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, [[0.5, "Body", 1]], "bullet"] call afl_medical_fnc_handleArmourMelting.sqf
 *
 * Public: No
 */


params ["_unit", "_allDamages", "_typeOfDamage", "_ammo"];

// OK what to do 
// Get armour from unit 
// Get damage from _ammo
// Set armour on unit

private _damageData = _allDamages select 0; // selection specific
_damageData params ["_engineDamage", "_bodyPart", "_realDamage"];
([_unit, _bodyPart] call FUNC(getArmourData)) params ["_armour", "_passthrough"];
(_ammo call FUNC(getAmmoData)) params ["_hit", "_caliber", "_typicalSpeed", "_grain"];

//Set new armour values here 
private _armourNew = (_armour - _hit*0.25) max 1;
private _passthroughNew = (_passthrough + _hit*0.05) min 1;

([_unit, _bodyPart,[_armourNew,_passthroughNew]] call FUNC(setArmourData));

_this;