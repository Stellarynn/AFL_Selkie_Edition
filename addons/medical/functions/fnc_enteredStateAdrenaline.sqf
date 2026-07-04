#include "..\script_component.hpp"

/*
 * Author: Stellarynn
 * 	Handler to unset the adrenaline variable after CBA settings time 
 *
 * Arguments:
 * 0: Unit that the variable is set on <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * 	
 *
 * Public: No
 */


params ["_unit"];

if (isNull _unit || {!isNil {_unit getVariable QEGVAR(medical,causeOfDeath)}} || {!isPlayer _unit}) exitWith {};

GVAR(adrenaline) = true;

[{GVAR(adrenaline) = false;},[], GVAR(adrenalineRushTime)] call CBA_fnc_waitAndExecute;


/* _unit addEventHandler ["Fired", {
	params ["_unit"];
	GVAR(adrenalineEnded) = true;
	_unit removeEventHandler [_thisEvent, _thisEventHandler];
}]; */
