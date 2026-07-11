class ACE_Medical_Treatment_Actions {
    class BasicBandage;
    class Carbonate;
    class FieldDressing;
    class CheckFracture;
	class CheckPulse;
	class Morphine;

    class ApplyNeckTourniquet: BasicBandage {
        displayName = ACECSTRING(medical_treatment,Apply_Tourniquet);
        displayNameProgress = ACECSTRING(medical_treatment,Applying_Tourniquet);
        icon = QPATHTOF(ui\tourniquet.paa);
        allowedSelections[] = {"Head"};
        items[] = {"ACE_tourniquet"};
        treatmentTime = QACEGVAR(medical_treatment,treatmentTimeTourniquet);
        condition = QUOTE(!([ARR_2(_patient,_bodyPart)] call ACEFUNC(medical_treatment,hasTourniquetAppliedTo)) && GVAR(neckTourniquet));
        callbackSuccess = QFUNC(neckTourniquet);
        litter[] = {};
        allowedUnderwater = 1;
    };

    class RemoveNeckTourniquet : ApplyNeckTourniquet {
        displayName = ACECSTRING(medical_treatment,Actions_RemoveTourniquet);
        displayNameProgress = ACECSTRING(medical_treatment,RemovingTourniquet);
        items[] = {};
        condition = QUOTE(([ARR_2(_patient,_bodyPart)] call ACEFUNC(medical_treatment,hasTourniquetAppliedTo)) && GVAR(neckTourniquet));
        callbackSuccess = QACEFUNC(medical_treatment,tourniquetRemove);
        allowedUnderwater = 1;
    };

	class CheckHemoglobin: CheckPulse {
		displayName = "Check Hemoglobin Levels";
        displayNameProgress = "Checking Hemoglobin Levels";
        animationMedicProne = "";
        animationMedicSelfProne = "";
		allowedSelections[] = {"LeftArm", "RightArm", "LeftLeg", "RightLeg"};
        callbackSuccess = QFUNC(checkHemoglobin);
        animationPatient = "";
        animationPatientUnconscious = "AinjPpneMstpSnonWrflDnon_rolltoback";
        animationPatientUnconsciousExcludeOn[] = {"ainjppnemstpsnonwrfldnon", "kat_recoveryposition"};
	};

    // Make KAM inspect cathether and saline flush respect med level settings
    class Inspect : Carbonate {
        medicRequired = QKEGVAR(pharma,medLvl_ApplyIV);
    };

    class NPWT: BasicBandage {
        callbackProgress = QFUNC(npwtProgress);
        callbackStart = QFUNC(npwtStart);
        callbackSuccess = QFUNC(npwtSuccess);
        callbackFailure = "";
        treatmentTime = QFUNC(npwtTime);
        condition = QFUNC(npwtCan);
        allowSelfTreatment = 1;
    };

    class SurgicalKit: FieldDressing {
        allowSelfTreatment = 1;
        callbackFailure = "";
        callBackProgress =  QFUNC(surgicalKitProgress);
        callBackStart = QFUNC(surgicalKitStart);
        callbackSuccess = QFUNC(surgicalKitSuccess);
        condition = QFUNC(surgicalKitCan);
        consumeItem = 0;
        treatmentTime = QFUNC(surgicalKitTime);
    };

    class OpenReduction: CheckFracture {
        items[] = {"ACE_surgicalKit"};
        consumeItem = 0;
    };

    class Expose: BasicBandage {
        items[] = {"ACE_surgicalKit"};
        consumeItem = 0;
    };

    class Incision: BasicBandage {
        consumeItem = 0;
        items[] = {"ACE_surgicalKit"};
    };

    class Clamp: BasicBandage {
        items[] = {"ACE_surgicalKit"};
        consumeItem = 0;
    };

    class Irrigate: BasicBandage {
        items[] = {};
        consumeItem = 0;
        condition = QFUNC(irrigateCan);
        callbackStart = QFUNC(irrigateStart);
    };

    class ResetSurgery: CheckFracture {
        items[] = {"ACE_surgicalKit"};
        consumeItem = 0;
    };

	class Pervitin: Morphine {
        displayName = "";
        displayNameProgress = "";
        allowedSelections[] = {""};
        allowSelfTreatment = 0;
        callbackSuccess = "";
    };

    class Reorientation : Carbonate {
        category = "examine";
    };

	class CheckArmourDamage : CheckHemoglobin {
		displayName = "Check Armour Damage";
		displayNameProgress = "Checking Armour Damage";
        animationMedicProne = "";
        animationMedicSelfProne = "";
		allowedSelections[] = {"All"};
        callbackSuccess = QFUNC(checkArmourDamage);
		treatmentTime = 2;
        animationPatient = "";
        animationPatientUnconscious = "AinjPpneMstpSnonWrflDnon_rolltoback";
        animationPatientUnconsciousExcludeOn[] = {"ainjppnemstpsnonwrfldnon", "kat_recoveryposition"};
		allowSelfTreatment = 1;
	};

	class RepairArmourDamage : CheckHemoglobin {
		displayName = "Patch Armour Damage";
		displayNameProgress = "Patching Armour Damage";
        animationMedicProne = "";
        animationMedicSelfProne = "";
		items[] = {"selkie_armourPlate"};
		allowedSelections[] = {"All"};
        callbackSuccess = QFUNC(repairArmourDamage);
		treatmentTime = 5;
        consumeItem = 1;
        animationPatient = "";
        animationPatientUnconscious = "AinjPpneMstpSnonWrflDnon_rolltoback";
        animationPatientUnconsciousExcludeOn[] = {"ainjppnemstpsnonwrfldnon", "kat_recoveryposition"};
		allowSelfTreatment = 1;
		litter[] = 
        {
            {},
            {"ACE_MedicalLitter_Biofoam"}
        };
	};

	/* class PatDown: BasicBandage {
        category = "examine";
        icon = "";
        treatmentLocations = 0;
        allowedSelections[] = {"All"};
        allowSelfTreatment = 1;
        medicRequired = 0;
        treatmentTime = 5;
        items[] = {};
        callbackSuccess = QFUNC(medical_success);
        consumeItem = 0;
        litter[] = {};
    };
	class UseFirefoam: PatDown {
		displayName = "Use Firefoam";
        category = "examine";
		items[] = {"selkie_fireFoam"};
        callbackSuccess = QFUNC(removeBurning);
		treatmentTime = 7;
        consumeItem = 1;
		animationCaller = "AinvPknlMstpSlayWrflDnon_medic1";
        icon = "OPTRE_Weapons\Items\icons\biofoam.paa";
        litter[] = 
        {
            {},
            {"ACE_MedicalLitter_Biofoam"}
        };
    }; */
};
