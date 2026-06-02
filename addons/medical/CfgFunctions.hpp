// overwrite ace functions
class CfgFunctions {
    class Overwrite_Medical_Treatment {
        tag = "ace_medical_treatment";

        class ACE_Medical_Treatment {
            class getBandageTime {
                file = QPATHTOF(functions\fnc_getBandageTime.sqf);
            };
        };
    };
	class Overwrite_medical_damage {
		tag = "ace_medical_damage";

		class ACE_Medical_Damage {
			class woundsHandlerArmorPenetration {
				file = QPATHTOF(functions\fnc_woundsHandlerArmorPenetration.sqf);
			};
			class getAmmoData {
				file = QPATHTOF(functions\fnc_getAmmoData.sqf);
			};
		};
	};

    class Overwrite_Pharma {
        tag = "kat_pharma";

        class KAT_Pharma {
            class getBloodVolumeChange {
                file = QPATHTOF(functions\ovr_getBloodVolumeChange.sqf);
            };
        };
    };
	class Overwrite_Vitals {
		tag = "kat_vitals";

		class kat_vitals {
			class handleOxygenFunction {
				file = QPATHTOF(functions\fnc_handleOxygenFunction.sqf);
			};
		};
	};
};
