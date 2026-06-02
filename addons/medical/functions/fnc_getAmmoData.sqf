#include "..\script_component.hpp"
/*
 * Author: LinkIsGrim
 * Returns base damage value, penetration factor, expected muzzle velocity, and grain of a given round, either from a cache or by reading the ammo config.
 *
 * Arguments:
 * 0: Ammo <STRING>
 *
 * Return Value:
 * Base damage value, caliber, muzzle velocity, grain <ARRAY of NUMBERS>
 *
 * Example:
 * "B_556x45_Ball" call ace_medical_damage_fnc_getAmmoData
 *
 * Public: No
 */


params ["_ammo"];

GVAR(ammoCache) getOrDefaultCall [toLowerANSI _ammo, {
    TRACE_1("Cache miss",_ammo);
    private _ammoConfig = configFile >> "CfgAmmo" >> _ammo;

    if (isNull _ammoConfig) then {
        [0, 0, 0, 0] // return
    } else {
        private _hit = getNumber (_ammoConfig >> "hit");
        private _caliber = getNumber (_ammoConfig >> "caliber");
        private _typicalSpeed = getNumber (_ammoConfig >> "typicalSpeed");
		private _grain = getNumber (_ammoConfig >> "grain");
        if (_grain isEqualTo 0) then {
            _grain = _hit * 0.01;
        }; 
        [_hit, _caliber, _typicalSpeed, _grain] // return
    };
}, true]
