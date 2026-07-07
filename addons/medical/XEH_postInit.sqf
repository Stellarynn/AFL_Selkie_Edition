#include "script_component.hpp"

#include "initKeybinds.inc.sqf"

// Register Events
[QGVAR(neckTourniquetLocal), LINKFUNC(neckTourniquetLocal)] call CFUNC(addEventHandler);
[QGVAR(neckTourniquetLocal), LINKFUNC(neckTourniquetEffects)] call CFUNC(addEventHandler);
[QGVAR(neckTourniquetLocal), KEFUNC(misc,setTourniquetTime)] call CFUNC(addEventHandler);

[QACEGVAR(medical_gui,updateBodyImage), LINKFUNC(ui_updateBodyImage)] call CFUNC(addEventHandler);

[QACEGVAR(medical_treatment,ivBagLocal), LINKFUNC(fluidBlock)] call CFUNC(addEventHandler);
[QACEGVAR(medical_treatment,ivBagLocal), LINKFUNC(salineFlush)] call CFUNC(addEventHandler);

[QGVAR(neckTourniquetVisual), LINKFUNC(neckTourniquetVisual)] call CFUNC(addEventHandler);

[QACEGVAR(medical_gui,updateInjuryListPart), LINKFUNC(ui_updateInjuryListPart)] call CFUNC(addEventHandler);

[QGVAR(npwtSuccessLocal), LINKFUNC(npwtSuccessLocal)] call CFUNC(addEventHandler);
[QGVAR(npwtProgressLocal), LINKFUNC(npwtProgressLocal)] call CFUNC(addEventHandler);

[QGVAR(surgicalKitProgressLocal), LINKFUNC(surgicalKitProgressLocal)] call CFUNC(addEventHandler);

//GVAR(wakeupListener) = [QEGVAR(medical,WakeUp), {FUNC(enteredStateAdrenaline)}] call CFUNC(addEventHandler);

// set coag hash
[] call FUNC(setCoagHash);

// set downgrade fluid hash
[] call FUNC(setConsumeFluidHash);

ACE_player call afl_medical_fnc_anemiaStateMachine;


ACE_player addEventHandler ["Respawn", {
	params ["_unit", "_corpse"];
	_unit call FUNC(resetArmourData);
}];

[missionNamespace, "ace_arsenal_displayOpened", [ACE_player], {
	params ["_displayNull", "_toggleSpace", "_unit"];
	_unit call FUNC(resetArmourData);
}] call BIS_fnc_addScriptedEventHandler;

[missionNamespace, "arsenalOpened", [ACE_player], {
	params ["_displayNull", "_toggleSpace", "_unit"];
	_unit call FUNC(resetArmourData);
}] call BIS_fnc_addScriptedEventHandler;


