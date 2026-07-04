#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

#define CBA_SETTINGS_CAT "AFL - Amy Functions Library: Medical"
#include "initSettings.inc.sqf"

ADDON = true;

GVAR(ammoCache) = createHashMap;
GVAR(armourCache) = createHashMap;

GVAR(adrenaline) = false;



/* EGVAR(medical,STATE_MACHINE) call CBA_statemachine_fnc_delete;
EGVAR(medical,STATE_MACHINE) = (configFile >> "AFL_Medical_StateMachine") call CBA_statemachine_fnc_createFromConfig; */
