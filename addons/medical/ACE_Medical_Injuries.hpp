

class ACE_Medical_Injuries {
	class damageTypes {
		class woundHandlers;
		class AOR_BlamiteBullet {
			class woundHandlers: woundHandlers {
				ADDON = QEFUNC(medical,handleSupercombine);
				ACEGVAR(medical_damage,armorPenetration) = QACEFUNC(medical_damage,woundsHandlerArmorPenetration);
			};
			class AOR_BlamiteWound {
				weighting[] = {{1.5, 1}, {0.35, 1}, {0.1, 1}, {0.1, 0}};
				sizeMultiplier = 0.8;
			};
		};
		class AOR_SpikeBullet {
			class woundHandlers: woundHandlers {
				ACEGVAR(medical_damage,armorPenetration) = QACEFUNC(medical_damage,woundsHandlerArmorPenetration);
			};
			class Avulsion {
				weighting[] = {{1, 1}, {0.8, 0}};
				painMultiplier = 0.7;
			};
			class Contusion {
				weighting[] = {{0.5, 0}, {0.35, 1}};
				sizeMultiplier = 1;
				painMultiplier = 0.7;
			};
			class Cut {
				weighting[] = {{1.5, 0}, {0.35, 1}, {0, 0}};
			};
			class AOR_SpikeWound {
				weighting[] = {{1.5, 1}, {0.35, 1}};
				damageMultiplier = 0.7;
			};
		};
		class AOR_BlamiteDetonated {
			thresholds[] = {{0,1}};
			selectionSpecific = 1;
			class Avulsion {
				weighting[] = {{0,1}};
				sizeMultiplier = 3;
				bleedingMultiplier = 10;
				painMultiplier = 2.5;
			};
		};
		class AOR_BluePlasma {
			class woundHandlers: woundHandlers {
				ADDON = QEFUNC(medical,handleArmourMelting);
				ACEGVAR(medical_damage,armorPenetration) = QACEFUNC(medical_damage,woundsHandlerArmorPenetration);
			};
			thresholds[] = {{20, 10}, {4.5, 2}, {3, 1}, {0, 1}};
			selectionSpecific = 1;
			class AOR_PlasmaBurn {
				weighting[] = {{1, 1}, {0.35, 1}, {0.01, 0}};
				sizeMultiplier = 0.2;
			};
			class Contusion {
				weighting[] = {{0.35, 0}, {0.35, 1}};
				sizeMultiplier = 2;
				painMultiplier = 1.5;
			};
			class AOR_PlasmaAvulsion {
				weighting[] = {{1.5, 0}, {1.5, 1}, {0.35, 1}, {0.35, 0}};
				sizeMultiplier = 0.7;
			};
		};
		class AOR_PinkPlasma: AOR_BluePlasma {
			thresholds[] = {{40, 30},{20, 10},{10, 5}, {4.5, 3}, {3, 2}, {0, 1}};
			class Contusion {
                weighting[] = {{0.2, 0}, {0.1, 1}};
                sizeMultiplier = 2;
				damageMultiplier = 5;
				painMultiplier = 3;
            };
			class AOR_PlasmaPenetrating {
				weighting[] = {{1, 1}, {0.35, 1}, {0.15, 0.5}};
				damageMultiplier = 5;
				sizeMultiplier = 3;
				bleedingMultiplier = 5;
			};
			class AOR_PlasmaAvulsion {
				damageMultiplier = 3;
				sizeMultiplier = 2;
				bleedingMultiplier = 3;
			};
		};
		class falling {
            thresholds[] = {{20, 50}, {10, 10}, {8, 4}, {3, 1}, {1, 0.5}, {1, 0}, {0.2, 0}, {0.1, 0}, {0, 0}}; // prevent subdividing wounds past FRACTURE_DAMAGE_THRESHOLD to ensure limp/fractue is triggered
            selectionSpecific = 0;
            class Abrasion {
                weighting[] = {{0.4, 0}, {0.2, 1}, {0, 0}};
                sizeMultiplier = 1;
            };
            class Contusion {
                weighting[] = {{0.4, 0}, {0.2, 1}};
                sizeMultiplier = 2;
            };
            class Crush {
                weighting[] = {{0.4, 1}, {0.2, 0}};
                sizeMultiplier = 0.5;
            };
        };
	};
};
