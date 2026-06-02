#include "..\script_component.hpp"
/*
 * Author: LinkIsGrim
 * Custom wounds handler for armor penetration. Calculates damage based on round material penetration and unit armor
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
 * [player, [[0.5, "Body", 1]], "bullet"] call ace_medical_damage_fnc_woundsHandlerArmorPenetration
 *
 * Public: No
 */

// REWORK TIME 

/////Params:
//params ["_unit", "_allDamages", "_typeOfDamage", "_ammo"];

//////_allDamages is an array with the first value being an array with the important numbers 
//private _damageData = _allDamages select 0; // selection specific
//_damageData params ["_engineDamage", "_bodyPart", "_realDamage"];
//

/////Obviously also must still get ammo data 
//(_ammo call FUNC(getAmmoData)) params ["_hit", "_penFactor", "_typicalSpeed"];

/////Something that's not being done is the armour numbers. This is basically being inferred from 
//_realDamage/_engineDamage
//////Tbh this should still be enough

// What needs to change?
// - Damage_Scaling_Factor might need to be replaced
//


/*

Penetration is affected by:
Ammo:
 - Speed -> Just use the same speed calc that ACE uses (private _bSpeed = (_realDamage/_hit) * (_typicalSpeed max 1);)
 - Hardness -> Caliber (private _bHardness = _caliber;)
 - Mass -> Create new field in ammo? Fallback derive from hit value (Problem is that with things like slugs and high cal rounds, the numbers might get extreme) (private _bMass = _hit * 0.015)
Armour 
 - Thickness -> Use armour value as thickness in mm (private _aThickness = _armour;)
 - Hardness -> Derive from passthrough value and armour value (private _aHardness = (_armour/100)/_passthrough;)
 - Impact Distribution -> Drop, can't really handle this one 
 - Angle of Impact -> automatically implemented within the engine damage value which will affect bullet speed

penCoef = (_bSpeed * _bMass)/(_aThickness max 1) * ((_aHardness/_bHardness) min (_bHardness/_aHardness));

damage = (_hit * penCoef) / DAMAGE_SCALING_FACTOR;

If speed is in m/s then I'd want mass in kg and thickness in mm in order to normalize things closer to 1

*/


// This gets close to vanilla values on FMJ ammo
#define DAMAGE_SCALING_FACTOR 10
#define UNSCALED_BASE_ARMOR 2


if (!ACEGVAR(medical,alternateArmorPenetration)) exitWith {_this};



params ["_unit", "_allDamages", "_typeOfDamage", "_ammo"];

private _damageData = _allDamages select 0; // selection specific
_damageData params ["_engineDamage", "_bodyPart", "_realDamage"];

// Get Armour values (write function for it)
([_unit, _bodyPart] call FUNC(getArmourData)) params ["_armour", "_passthrough"];
(_ammo call FUNC(getAmmoData)) params ["_hit", "_caliber", "_typicalSpeed", "_grain"];

if (_hit <= 0) exitWith {_this};

if (GVAR(selkieArmourPenetration)) then {

	private _bSpeed = ((_realDamage/_hit) min 1) * (_typicalSpeed max 1);
	private _bHardness = _caliber max 0.1;
	private _bMass = _grain;

	private _aThickness = (_armour max 1);
	private _aHardness = ((_armour/100)/(_passthrough max 0.0001)) max 0.0001;

	private _penCoef = (_bSpeed * _bMass)/((_aThickness * _aHardness) max 1) * ((_aHardness/_bHardness) min (_bHardness/_aHardness));

	private _finalDamage = (_hit * _penCoef) / GVAR(damageScalingFactor);

	//systemChat format["Pen Coef: %1   Final Damage: %2",_penCoef,_finalDamage];

	_damageData set [0, _finalDamage];

	_this // return

} else {

	private _armorLevelStep = [2, 4] select (_bodyPart == "body");
	private _armor = (_realDamage/_engineDamage) - UNSCALED_BASE_ARMOR; // remove base armor
	private _penFactor = _caliber * 0.015;

	// There's no need to calculate penetration if there is no armor to begin with, base damage handling is good enough in this case
	if (_armor <= _armorLevelStep) exitWith {
		TRACE_3("skipping no armor",_armor,_bodyPart,_armorLevelStep);
		_this // return
	};

	// Cap at Armor Level V
	// Jumping from no armor to armor level 1 is 2 steps
	private _armorLevel = 0 max (round ((_armor - (_armorLevelStep * 2)) / _armorLevelStep)) min 4;
	TRACE_3("gotArmorLevel",_armorLevel,_armor,_armorLevelStep);

	// Armor RHA equivalent, non-linear, ref \a3\Data_F\Penetration\armour_plate/thin/medium/heavy.bisurf
	// Divided by 2 to keep inline with vanilla caliber values
	private _armorThickness = [
		6,
		15,
		21,
		40,
		55
	] select _armorLevel;
	TRACE_1("gotArmorThickness",_armorThickness);

	// Impact damage is hit * (impactSpeed / typicalSpeed): https://community.bistudio.com/wiki/CfgAmmo_Config_Reference#typicalSpeed
	// Impact damage is already lowered by engine based on hit angle, so speed and therefore penetration are also naturally lowered
	// Assume typicalSpeed < 1 means no damage dropoff
	private _impactSpeed = (_realDamage/_hit) * (_typicalSpeed max 1);

	private _penDepth = _penFactor * _impactSpeed;

	// Max damage is the config value, go down from there based on armor penetration
	private _finalDamage = (_hit * ((_penDepth/_armorThickness) min 1)) / DAMAGE_SCALING_FACTOR;
	_damageData set [0, _finalDamage];

	TRACE_3("Armor penetration handled, passing damage",_finalDamage,_damageData,_allDamages);

	_this // return

};


