#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "afl_main",
            "afl_misc",
            "ace_medical",
            "ace_medical_damage",
            "ace_medical_treatment",
            "ace_medical_gui",
            "ace_medical_feedback",
            "ace_medical_engine",
            "kat_vitals",
            "kat_circulation",
            "kat_breathing",
            "kat_surgery",
            "kat_misc",
            "kat_gui",
            "kat_airway",
            "kat_pharma",
            "kat_vitals",
            "kat_stretcher",
            "kat_pharma"
        };
        author = "flufflesamy, Stellarynn";
        VERSION_CONFIG;
    };
};

class CfgAmmo {
	class CA_Magazine;
	class OPTRE_sticky_explosion_base;
	class sel_supercombine_explosive: OPTRE_sticky_explosion_base
	{
		dangerRadiusHit = 50;
		deflecting = -3;
		deflectionSlowDown = 10;
		explosionEffectsRadius = 1.5;
		hit = 50;
		indirectHit = 10;
		indirectHitRange = 2;
		craterShape = "\OPTRE_FC_Weapons\Data\plasma_crater_purple.p3d";
		model = "\OPTRE_FC_Weapons\data\bolt_purple.p3d";
		explosionEffects = "ImpactPlasmaExpPink";
		CraterWaterEffects = "ImpactEffectsWaterExplosion";
		ACE_damageType = "AOR_BlamiteExplosive";
	};


	class kat_Pervitin: CA_Magazine {
        scope = 0;
		scopeArsenal = 0;
        displayName = "";
        descriptionShort = "";
        model = "";
        picture = "";
        ammo = "";
        count = 0;
        mass = 10000;
        ACE_isMedicalItem = 0;
        ACE_asItem = 0;
    };
};

class CfgWeapons {
	class ACE_ItemCore;
	class CBA_MiscItem_ItemInfo;
	class selkie_fireFoam: ACE_ItemCore {
        scope = 2;
        author = "Stellarynn";
        model = "\OPTRE_Weapons\items\Biofoam.p3d";
        picture = "\OPTRE_weapons\items\icons\biofoam.paa";
        displayName = "Firefoam";
        descriptionShort = "Fire extinguishing foam canister";
        descriptionUse = "Pressurized foam used to rapidly smother and extinguish small fires";
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 2;
        };
    };
	class selkie_armourPlate: ACE_ItemCore {
		scope = 2;
        author = "Stellarynn";
        model = "\OPTRE_Weapons\items\Biofoam.p3d";
        picture = "\OPTRE_weapons\items\icons\biofoam.paa";
        displayName = "Armour Plate Patch";
        descriptionShort = "Rapid hardening foam used to patch damaged armour";
        descriptionUse = "Pressurized foam used to rapidly patch damaged composite armour";
        ACE_isMedicalItem = 1;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 5;
        };
	};
};

#include "CfgFunctions.hpp"
#include "CfgEventHandlers.hpp"
#include "ACE_Medical_Treatment_Actions.hpp"
#include "ACE_Medical_Injuries.hpp"
#include "ui\gui.hpp"
