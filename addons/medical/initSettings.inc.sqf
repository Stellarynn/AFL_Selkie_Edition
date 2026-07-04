[
    QGVAR(bandageTimeS),
    "SLIDER",
    [LLSTRING(Setting_BandageTimeS), LLSTRING(Setting_BandageTimeS_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_Bandaging)],
    [0, 20, 4, 1],
    1
] call CFUNC(addSetting);

[
    QGVAR(bandageTimeM),
    "SLIDER",
    [LLSTRING(Setting_BandageTimeM), LLSTRING(Setting_BandageTimeM_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_Bandaging)],
    [0, 20, 6, 1],
    1
] call CFUNC(addSetting);

[
    QGVAR(bandageTimeL),
    "SLIDER",
    [LLSTRING(Setting_BandageTimeL), LLSTRING(Setting_BandageTimeL_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_Bandaging)],
    [0, 20, 8, 1],
    1
] call CFUNC(addSetting);

[
    QGVAR(npwtSelfTreatment),
    "LIST",
    [LLSTRING(Setting_NPWTSelfTreatment), LLSTRING(Setting_NPWTSelfTreatment_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_NPWT)],
    [
        [0, 1, 2],
        [
            LLSTRING(Setting_NPWTSelfTreatment_No),
            LLSTRING(Setting_NPWTSelfTreatment_BodyAndLegs),
            LLSTRING(Setting_NPWTSelfTreatment_Yes)
        ],
        0 // Default is No
    ],
    1
] call CFUNC(addSetting);

[
    QGVAR(npwtBandageTime),
    "SLIDER",
    [LLSTRING(Setting_NPWTBandageTime), LLSTRING(Setting_NPWTBandageTime_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_NPWT)],
    [0, 15.0, 5.0, 1],
    1
] call CFUNC(addSetting);

[
    QGVAR(npwtStitchTime),
    "SLIDER",
    [LLSTRING(Setting_NPWTStitchTime), LLSTRING(Setting_NPWTStitchTime_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_NPWT)],
    [0, 15.0, 3.0, 1],
    1
] call CFUNC(addSetting);

[
    QGVAR(npwtNormalize),
    "CHECKBOX",
    [LLSTRING(Setting_NPWTNormalize), LLSTRING(Setting_NPWTNormalize_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_NPWT)],
    [true],
    1
] call CFUNC(addSetting);

[
    QGVAR(npwtNormalizeProp),
    "SLIDER",
    [LLSTRING(Setting_NPWTNormalizeProp), LLSTRING(Setting_NPWTNormalizeProp_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_NPWT)],
    [0, 1.00, 0.50, 2, true],
    1
] call CFUNC(addSetting);

[
    QGVAR(npwtNormalizeCoef),
    "SLIDER",
    [LLSTRING(Setting_NPWTNormalizeCoef), LLSTRING(Setting_NPWTNormalizeCoef_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_NPWT)],
    [0, 5.00, 1.25, 2],
    1
] call CFUNC(addSetting);

[
    QGVAR(neckTourniquet),
    "CHECKBOX",
    [LLSTRING(Setting_NeckTourniquet), LLSTRING(Setting_NeckTourniquet_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_Bandaging)],
    [true],
    1
] call CFUNC(addSetting);

[
    QGVAR(enableFluidBlock),
    "CHECKBOX",
    [LLSTRING(Setting_IV_BlockEnable), LLSTRING(Setting_IV_BlockEnable_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_IV)],
    [true],
    1
] call CFUNC(addSetting);

[
    QGVAR(fluidBlockCoef),
    "SLIDER",
    [LLSTRING(Setting_IV_BlockCoef), LLSTRING(Setting_IV_BlockCoef_Description)],
    [LLSTRING(Setting_Category), LLSTRING(Setting_IV)],
    [0.05, 10.00, 1.00, 2, false],
    1
] call CFUNC(addSetting);

[
    QGVAR(patDownIntensity),
    "SLIDER",
    ["Fire Pat Down Strength", "Value that fire intensity is multiplied by after a pat down action. Lower is a greater reduction."],
    [LLSTRING(Setting_Category), "Fire"],
    [0.00, 0.99, 0.8, 2, false],
    1
] call CFUNC(addSetting);

[
    QGVAR(selkieArmourPenetration),
    "CHECKBOX",
    ["Toggle Selkie Armour Penetration", "Advanced armour penetration that factors in the full armour and ammo values."],
    ["Selkie Enhancements", "Armour Enhancements"],
    [true],
    1
] call CFUNC(addSetting);

[
    QGVAR(damageScalingFactor),
    "SLIDER",
    ["Damage Scaling Factor", "Scales damage to an expected amount for vanilla. Starts at 10. Small adjustments will have a big impact."],
    ["Selkie Enhancements", "Armour Enhancements"],
    [1.0,100.0,10.0,1,false],
    1
] call CFUNC(addSetting);

[
    QGVAR(smallBlamiteCombineAmount),
    "SLIDER",
    ["Small Blamite Supercombine Amount", "The amount that a small blamite wound contributes towards a supercombine."],
    ["Selkie Enhancements", "Supercombine"],
    [1,30,2,0,false],
    1
] call CFUNC(addSetting);

[
    QGVAR(mediumBlamiteCombineAmount),
    "SLIDER",
    ["Medium Blamite Supercombine Amount", "The amount that a medium blamite wound contributes towards a supercombine."],
    ["Selkie Enhancements", "Supercombine"],
    [1,30,3,0,false],
    1
] call CFUNC(addSetting);

[
    QGVAR(largeBlamiteCombineAmount),
    "SLIDER",
    ["Large Blamite Supercombine Amount", "The amount that a Large blamite wound contributes towards a supercombine."],
    ["Selkie Enhancements", "Supercombine"],
    [1,30,5,0,false],
    1
] call CFUNC(addSetting);

[
    QGVAR(blamiteSupercombineThreshold),
    "SLIDER",
    ["Blamite Supercombine Threshold", "How many wounds need to be combined to cause a supercombine."],
    ["Selkie Enhancements", "Supercombine"],
    [1,50,10,0,false],
    1
] call CFUNC(addSetting);

[
    QGVAR(adrenalineRushTime),
    "SLIDER",
    ["Uncon Delay After Wakeup","How long after waking up before the next time the player can go unconscious."],
    ["Selkie Enhancements", "Adrenaline Rush"],
    [1,30,8,0,false],
    1
] call CFUNC(addSetting);
