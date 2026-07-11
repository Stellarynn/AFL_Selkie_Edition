#include "..\script_component.hpp"
/*
 * Author: tcvm, modified by Stellarynn
 * Decreases burning intensity by amount specified in CBA settings on successful medical action.
 * The medical action is looped until the user stops the interaction or the unit is no longer burning.
 *
 * Arguments:
 * 0: Medic <OBJECT>
 * 1: Patient <OBJECT>
 * 2: Body Part <STRING>
 * 3: Treatment <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_fire_fnc_medical_success
 *
 * Public: No
 */

params ["_medic", "_patient", "_bodyPart", "_classname"];

private _intensity = _patient getVariable [QGVAR(intensity), 0];
_intensity = _intensity * GVAR(patDownIntensity);

_patient setVariable [QGVAR(intensity), _intensity, true];

// If the unit is still burning, loop the medical action
if !(_patient call FUNC(isBurning)) exitWith {
    TRACE_1("patient no longer burning, quitting",_this);
};

TRACE_1("patient still burning, looping",_this);

if (ACEGVAR(medical_gui,pendingReopen)) then {
    TRACE_1("temporarily blocking medical menu reopen",_this);

    ACEGVAR(medical_gui,pendingReopen) = false;
    [{ACEGVAR(medical_gui,pendingReopen) = true}] call CBA_fnc_execNextFrame;
};

[_medic, _patient, _bodyPart, _classname] call ACEFUNC(medical_treatment,treatment);
