/// Match by source as well as state. Several modules use the same names for unrelated clothing.
/proc/get_unathi_clothing_sheet(source_icon, config_worn, colors, sharp_snout, digitigrade)
	var/static/list/normal_sheets = list(
		'icons/mob/clothing/feet.dmi' = 'modular_bandastation/species/icons/unathi/clothing/feet.dmi',
		'icons/mob/clothing/head/beanie.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_beanie.dmi',
		'icons/mob/clothing/head/bio.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_bio.dmi',
		'icons/mob/clothing/head/chaplain.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_chaplain.dmi',
		'icons/mob/clothing/head/costume.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_costume.dmi',
		'icons/mob/clothing/head/cowboy.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_cowboy.dmi',
		'icons/mob/clothing/head/ethereal.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_ethereal.dmi',
		'icons/mob/clothing/head/hats.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_hats.dmi',
		'icons/mob/clothing/head/helmet.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_helmet.dmi',
		'icons/mob/clothing/head/moth.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_moth.dmi',
		'icons/mob/clothing/head/plasmaman_head.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_plasmaman_head.dmi',
		'icons/mob/clothing/head/spacehelm.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_spacehelm.dmi',
		'icons/mob/clothing/head/utility.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_utility.dmi',
		'icons/mob/clothing/head/winterhood.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_winterhood.dmi',
		'icons/mob/clothing/head/wizard.dmi' = 'modular_bandastation/species/icons/unathi/clothing/head_wizard.dmi',
		'icons/mob/clothing/mask.dmi' = 'modular_bandastation/species/icons/unathi/clothing/mask.dmi',
		'icons/mob/clothing/modsuit/mod_clothing.dmi' = 'modular_bandastation/species/icons/unathi/clothing/modsuit_mod_clothing.dmi',
		'icons/mob/clothing/modsuit/mod_modules.dmi' = 'modular_bandastation/species/icons/unathi/clothing/modsuit_mod_modules.dmi',
		'icons/mob/clothing/neck.dmi' = 'modular_bandastation/species/icons/unathi/clothing/neck.dmi',
		'icons/mob/clothing/suits/armor.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_armor.dmi',
		'icons/mob/clothing/suits/bio.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_bio.dmi',
		'icons/mob/clothing/suits/chaplain.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_chaplain.dmi',
		'icons/mob/clothing/suits/costume.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_costume.dmi',
		'icons/mob/clothing/suits/ethereal.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_ethereal.dmi',
		'icons/mob/clothing/suits/jacket.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_jacket.dmi',
		'icons/mob/clothing/suits/labcoat.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_labcoat.dmi',
		'icons/mob/clothing/suits/moth.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_moth.dmi',
		'icons/mob/clothing/suits/pillow.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_pillow.dmi',
		'icons/mob/clothing/suits/spacesuit.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_spacesuit.dmi',
		'icons/mob/clothing/suits/utility.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_utility.dmi',
		'icons/mob/clothing/suits/wintercoat.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_wintercoat.dmi',
		'icons/mob/clothing/suits/wizard.dmi' = 'modular_bandastation/species/icons/unathi/clothing/suits_wizard.dmi',
		'icons/mob/clothing/under/captain.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_captain.dmi',
		'icons/mob/clothing/under/cargo.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_cargo.dmi',
		'icons/mob/clothing/under/centcom.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_centcom.dmi',
		'icons/mob/clothing/under/civilian.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_civilian.dmi',
		'icons/mob/clothing/under/color.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_color.dmi',
		'icons/mob/clothing/under/costume.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_costume.dmi',
		'icons/mob/clothing/under/dress.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_dress.dmi',
		'icons/mob/clothing/under/engineering.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_engineering.dmi',
		'icons/mob/clothing/under/ethereal.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_ethereal.dmi',
		'icons/mob/clothing/under/lawyer_galaxy.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_lawyer_galaxy.dmi',
		'icons/mob/clothing/under/masking_helpers.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_masking_helpers.dmi',
		'icons/mob/clothing/under/medical.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_medical.dmi',
		'icons/mob/clothing/under/misc.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_misc.dmi',
		'icons/mob/clothing/under/plasmaman.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_plasmaman.dmi',
		'icons/mob/clothing/under/rnd.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_rnd.dmi',
		'icons/mob/clothing/under/security.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_security.dmi',
		'icons/mob/clothing/under/shorts_pants_shirts.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts.dmi',
		'icons/mob/clothing/under/station_trait.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_station_trait.dmi',
		'icons/mob/clothing/under/suits.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_suits.dmi',
		'icons/mob/clothing/under/syndicate.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_syndicate.dmi',
		'icons/mob/clothing/under/trek.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_trek.dmi',
		'icons/mob/large-worn-icons/64x64/head.dmi' = 'modular_bandastation/species/icons/unathi/clothing/large_head.dmi',
		'icons/obj/antags/ninja/mod_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/ninja_mod_worn.dmi',
		'icons/obj/clothing/head/beret.dmi' = 'modular_bandastation/species/icons/unathi/clothing/obj_clothing_head_beret.dmi',
		'icons/obj/tapes.dmi' = 'modular_bandastation/species/icons/unathi/clothing/obj_tapes.dmi',
		'modular_bandastation/aesthetics/bedsheet/icons/mob/bedsheet.dmi' = 'modular_bandastation/species/icons/unathi/clothing/aesthetics_bedsheet_bedsheet.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/cloaks/cloaks.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_cloaks_cloaks.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/head/hats.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_head_hats.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/head/winterhood.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_head_winterhood.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/mask/mask.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_mask_mask.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/modsuit/mod_clothing.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_modsuit_mod_clothing.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/suits/armor.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_suits_armor.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/suits/jacket.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_suits_jacket.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/suits/wintercoat.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_suits_wintercoat.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/under/centcom.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_under_centcom.dmi',
		'modular_bandastation/explorers/icons/gear_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/explorers_gear_worn.dmi',
		'modular_bandastation/explorers/icons/suits_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/explorers_suits_worn.dmi',
		'modular_bandastation/explorers/icons/uniforms_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/explorers_uniforms_worn.dmi',
		'modular_bandastation/objects/icons/mob/clothing/cloaks.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_cloaks.dmi',
		'modular_bandastation/objects/icons/mob/clothing/head/cap.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_head_cap.dmi',
		'modular_bandastation/objects/icons/mob/clothing/head/cowboy.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_head_cowboy.dmi',
		'modular_bandastation/objects/icons/mob/clothing/head/hats.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_head_hats.dmi',
		'modular_bandastation/objects/icons/mob/clothing/head/helmet.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_head_helmet.dmi',
		'modular_bandastation/objects/icons/mob/clothing/head/hood.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_head_hood.dmi',
		'modular_bandastation/objects/icons/mob/clothing/head/masks.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_head_masks.dmi',
		'modular_bandastation/objects/icons/mob/clothing/head/plasmaman_head.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_head_plasmaman_head.dmi',
		'modular_bandastation/objects/icons/mob/clothing/head/winterhood.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_head_winterhood.dmi',
		'modular_bandastation/objects/icons/mob/clothing/mask/carnival.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival.dmi',
		'modular_bandastation/objects/icons/mob/clothing/modsuit/mod_clothing.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_modsuit_mod_clothing.dmi',
		'modular_bandastation/objects/icons/mob/clothing/neck.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_neck.dmi',
		'modular_bandastation/objects/icons/mob/clothing/subscription_costumes.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_subscription_costumes.dmi',
		'modular_bandastation/objects/icons/mob/clothing/suits/armor.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_suits_armor.dmi',
		'modular_bandastation/objects/icons/mob/clothing/suits/bomber.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_suits_bomber.dmi',
		'modular_bandastation/objects/icons/mob/clothing/suits/carnival.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_suits_carnival.dmi',
		'modular_bandastation/objects/icons/mob/clothing/suits/holiday.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_suits_holiday.dmi',
		'modular_bandastation/objects/icons/mob/clothing/suits/jacket.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_suits_jacket.dmi',
		'modular_bandastation/objects/icons/mob/clothing/suits/magistrate.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_suits_magistrate.dmi',
		'modular_bandastation/objects/icons/mob/clothing/suits/suits.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_suits_suits.dmi',
		'modular_bandastation/objects/icons/mob/clothing/suits/wintercoat.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_suits_wintercoat.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/blueshield.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_blueshield.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/carnival.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_carnival.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/engineering.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_engineering.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/etamin_ind.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_etamin_ind.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/inferno.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_inferno.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/magistrate.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_magistrate.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/medical.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_medical.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/nanotrasen_representative.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_nanotrasen_representative.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/plasmaman.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_plasmaman.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/rnd.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_rnd.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/security.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_security.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/tsf.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_tsf.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/under.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_under.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/ussp.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_ussp.dmi',
		'modular_bandastation/objects/icons/obj/clothing/primera_costumes.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_obj_clothing_primera_costumes.dmi',
		'modular_bandastation/objects/icons/obj/clothing/representative_clothing.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_obj_clothing_representative_clothing.dmi',
		'modular_bandastation/overmap/icons/comet_clothing_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/overmap_comet_clothing_worn.dmi',
		'modular_bandastation/overmap/icons/corsair_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/overmap_corsair_worn.dmi',
		'modular_bandastation/overmap/icons/diner_clothing_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/overmap_diner_clothing_worn.dmi',
		'modular_bandastation/overmap/icons/diner_enviro_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/overmap_diner_enviro_worn.dmi',
		'modular_bandastation/prime_only/icons/centcom/mod_delta.dmi' = 'modular_bandastation/species/icons/unathi/clothing/prime_only_centcom_mod_delta.dmi',
		'modular_bandastation/prime_only/icons/centcom/normandy_suit.dmi' = 'modular_bandastation/species/icons/unathi/clothing/prime_only_centcom_normandy_suit.dmi',
		'modular_bandastation/prime_only/icons/mob/mod_midnight.dmi' = 'modular_bandastation/species/icons/unathi/clothing/prime_only_mod_midnight.dmi',
		'modular_bandastation/uplink_items/icons/holo_cigar_mask.dmi' = 'modular_bandastation/species/icons/unathi/clothing/uplink_items_holo_cigar_mask.dmi',
	)
	var/static/list/sharp_sheets = list(
		'icons/mob/clothing/mask.dmi' = 'modular_bandastation/species/icons/unathi/clothing/mask_sharp.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/mask/mask.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_mask_mask_sharp.dmi',
		'modular_bandastation/objects/icons/mob/clothing/head/masks.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_head_masks_sharp.dmi',
		'modular_bandastation/objects/icons/mob/clothing/mask/carnival.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival_sharp.dmi',
		'modular_bandastation/objects/icons/obj/clothing/primera_costumes.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_obj_clothing_primera_costumes_sharp.dmi',
		'modular_bandastation/uplink_items/icons/holo_cigar_mask.dmi' = 'modular_bandastation/species/icons/unathi/clothing/uplink_items_holo_cigar_mask_sharp.dmi',
	)
	var/static/list/digi_sheets = list(
		'icons/mob/clothing/modsuit/mod_clothing.dmi' = 'modular_bandastation/species/icons/unathi/clothing/modsuit_mod_clothing_digi.dmi',
		'icons/mob/clothing/under/captain.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_captain_digi.dmi',
		'icons/mob/clothing/under/cargo.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_cargo_digi.dmi',
		'icons/mob/clothing/under/centcom.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_centcom_digi.dmi',
		'icons/mob/clothing/under/civilian.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_civilian_digi.dmi',
		'icons/mob/clothing/under/color.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_color_digi.dmi',
		'icons/mob/clothing/under/costume.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_costume_digi.dmi',
		'icons/mob/clothing/under/dress.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_dress_digi.dmi',
		'icons/mob/clothing/under/engineering.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_engineering_digi.dmi',
		'icons/mob/clothing/under/ethereal.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_ethereal_digi.dmi',
		'icons/mob/clothing/under/lawyer_galaxy.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_lawyer_galaxy_digi.dmi',
		'icons/mob/clothing/under/masking_helpers.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_masking_helpers_digi.dmi',
		'icons/mob/clothing/under/medical.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_medical_digi.dmi',
		'icons/mob/clothing/under/misc.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_misc_digi.dmi',
		'icons/mob/clothing/under/plasmaman.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_plasmaman_digi.dmi',
		'icons/mob/clothing/under/rnd.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_rnd_digi.dmi',
		'icons/mob/clothing/under/security.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_security_digi.dmi',
		'icons/mob/clothing/under/shorts_pants_shirts.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts_digi.dmi',
		'icons/mob/clothing/under/station_trait.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_station_trait_digi.dmi',
		'icons/mob/clothing/under/suits.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_suits_digi.dmi',
		'icons/mob/clothing/under/syndicate.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_syndicate_digi.dmi',
		'icons/mob/clothing/under/syndicate_souvenir.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_syndicate_souvenir_digi.dmi',
		'icons/mob/clothing/under/trek.dmi' = 'modular_bandastation/species/icons/unathi/clothing/under_trek_digi.dmi',
		'icons/obj/antags/ninja/mod_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/ninja_mod_worn_digi.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/modsuit/mod_clothing.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_modsuit_mod_clothing_digi.dmi',
		'modular_bandastation/aesthetics/clothing/centcom/icons/mob/clothing/under/centcom.dmi' = 'modular_bandastation/species/icons/unathi/clothing/centcom_under_centcom_digi.dmi',
		'modular_bandastation/explorers/icons/uniforms_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/explorers_uniforms_worn_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/modsuit/mod_clothing.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_modsuit_mod_clothing_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/subscription_costumes.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_subscription_costumes_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/blueshield.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_blueshield_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/carnival.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_carnival_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/engineering.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_engineering_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/etamin_ind.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_etamin_ind_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/inferno.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_inferno_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/magistrate.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_magistrate_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/medical.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_medical_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/nanotrasen_representative.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_nanotrasen_representative_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/plasmaman.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_plasmaman_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/rnd.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_rnd_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/security.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_security_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/tsf.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_tsf_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/under.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_under_digi.dmi',
		'modular_bandastation/objects/icons/mob/clothing/under/ussp.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_under_ussp_digi.dmi',
		'modular_bandastation/objects/icons/obj/clothing/primera_costumes.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_obj_clothing_primera_costumes_digi.dmi',
		'modular_bandastation/objects/icons/obj/clothing/representative_clothing.dmi' = 'modular_bandastation/species/icons/unathi/clothing/objects_obj_clothing_representative_clothing_digi.dmi',
		'modular_bandastation/overmap/icons/comet_clothing_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/overmap_comet_clothing_worn_digi.dmi',
		'modular_bandastation/overmap/icons/corsair_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/overmap_corsair_worn_digi.dmi',
		'modular_bandastation/overmap/icons/diner_clothing_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/overmap_diner_clothing_worn_digi.dmi',
		'modular_bandastation/overmap/icons/diner_enviro_worn.dmi' = 'modular_bandastation/species/icons/unathi/clothing/overmap_diner_enviro_worn_digi.dmi',
		'modular_bandastation/prime_only/icons/centcom/mod_delta.dmi' = 'modular_bandastation/species/icons/unathi/clothing/prime_only_centcom_mod_delta_digi.dmi',
		'modular_bandastation/prime_only/icons/mob/mod_midnight.dmi' = 'modular_bandastation/species/icons/unathi/clothing/prime_only_mod_midnight_digi.dmi',
	)
	var/static/list/normal_configs = list(
		/datum/greyscale_config/bandana/skull/worn = /datum/greyscale_config/bandana/skull/worn/unathi,
		/datum/greyscale_config/bandana/striped/worn = /datum/greyscale_config/bandana/striped/worn/unathi,
		/datum/greyscale_config/bandana/worn = /datum/greyscale_config/bandana/worn/unathi,
		/datum/greyscale_config/beanie/worn = /datum/greyscale_config/beanie/worn/unathi,
		/datum/greyscale_config/beret/worn = /datum/greyscale_config/beret/worn/unathi,
		/datum/greyscale_config/beret_badge/worn = /datum/greyscale_config/beret_badge/worn/unathi,
		/datum/greyscale_config/breathscarf/worn = /datum/greyscale_config/breathscarf/worn/unathi,
		/datum/greyscale_config/buttondown_shorts/worn = /datum/greyscale_config/buttondown_shorts/worn/unathi,
		/datum/greyscale_config/buttondown_skirt/worn = /datum/greyscale_config/buttondown_skirt/worn/unathi,
		/datum/greyscale_config/buttondown_slacks/worn = /datum/greyscale_config/buttondown_slacks/worn/unathi,
		/datum/greyscale_config/carnival_dress_corset/worn = /datum/greyscale_config/carnival_dress_corset/worn/unathi,
		/datum/greyscale_config/carnival_formal/worn = /datum/greyscale_config/carnival_formal/worn/unathi,
		/datum/greyscale_config/carnival_mask_colored/worn = /datum/greyscale_config/carnival_mask_colored/worn/unathi,
		/datum/greyscale_config/carnival_mask_feather/worn = /datum/greyscale_config/carnival_mask_feather/worn/unathi,
		/datum/greyscale_config/carnival_mask_half/worn = /datum/greyscale_config/carnival_mask_half/worn/unathi,
		/datum/greyscale_config/carnival_mask_triangles/worn = /datum/greyscale_config/carnival_mask_triangles/worn/unathi,
		/datum/greyscale_config/colorable_cloak/worn = /datum/greyscale_config/colorable_cloak/worn/unathi,
		/datum/greyscale_config/eth_raincoat/worn = /datum/greyscale_config/eth_raincoat/worn/unathi,
		/datum/greyscale_config/eth_tunic/worn = /datum/greyscale_config/eth_tunic/worn/unathi,
		/datum/greyscale_config/evening_dress/worn = /datum/greyscale_config/evening_dress/worn/unathi,
		/datum/greyscale_config/facescarf/worn = /datum/greyscale_config/facescarf/worn/unathi,
		/datum/greyscale_config/fancy_coat/worn = /datum/greyscale_config/fancy_coat/worn/unathi,
		/datum/greyscale_config/fedora/worn = /datum/greyscale_config/fedora/worn/unathi,
		/datum/greyscale_config/festive_hat/worn = /datum/greyscale_config/festive_hat/worn/unathi,
		/datum/greyscale_config/football_helmet/worn = /datum/greyscale_config/football_helmet/worn/unathi,
		/datum/greyscale_config/hawaiian_shirt/worn = /datum/greyscale_config/hawaiian_shirt/worn/unathi,
		/datum/greyscale_config/heck_helmet/worn = /datum/greyscale_config/heck_helmet/worn/unathi,
		/datum/greyscale_config/hoodie_pullover/worn = /datum/greyscale_config/hoodie_pullover/worn/unathi,
		/datum/greyscale_config/hoodie_pullover_hood/worn = /datum/greyscale_config/hoodie_pullover_hood/worn/unathi,
		/datum/greyscale_config/hoodie_zipup/worn = /datum/greyscale_config/hoodie_zipup/worn/unathi,
		/datum/greyscale_config/hoodie_zipup_hood/worn = /datum/greyscale_config/hoodie_zipup_hood/worn/unathi,
		/datum/greyscale_config/infinity_scarf/worn = /datum/greyscale_config/infinity_scarf/worn/unathi,
		/datum/greyscale_config/jacket_oversized/worn = /datum/greyscale_config/jacket_oversized/worn/unathi,
		/datum/greyscale_config/jeans/worn = /datum/greyscale_config/jeans/worn/unathi,
		/datum/greyscale_config/jester_suit/worn = /datum/greyscale_config/jester_suit/worn/unathi,
		/datum/greyscale_config/jester_suit_alt/worn = /datum/greyscale_config/jester_suit_alt/worn/unathi,
		/datum/greyscale_config/jumpsuit/prison/worn = /datum/greyscale_config/jumpsuit/prison/worn/unathi,
		/datum/greyscale_config/jumpsuit/worn = /datum/greyscale_config/jumpsuit/worn/unathi,
		/datum/greyscale_config/kitsune/worn = /datum/greyscale_config/kitsune/worn/unathi,
		/datum/greyscale_config/labcoat/worn = /datum/greyscale_config/labcoat/worn/unathi,
		/datum/greyscale_config/lizard_hat/worn = /datum/greyscale_config/lizard_hat/worn/unathi,
		/datum/greyscale_config/maid/worn = /datum/greyscale_config/maid/worn/unathi,
		/datum/greyscale_config/mothcoat/worn = /datum/greyscale_config/mothcoat/worn/unathi,
		/datum/greyscale_config/mothcoat_winter/worn = /datum/greyscale_config/mothcoat_winter/worn/unathi,
		/datum/greyscale_config/plaidskirt/worn = /datum/greyscale_config/plaidskirt/worn/unathi,
		/datum/greyscale_config/rebellion_mask/worn = /datum/greyscale_config/rebellion_mask/worn/unathi,
		/datum/greyscale_config/robe_cape/worn = /datum/greyscale_config/robe_cape/worn/unathi,
		/datum/greyscale_config/sailor_dress/worn = /datum/greyscale_config/sailor_dress/worn/unathi,
		/datum/greyscale_config/scarf/worn = /datum/greyscale_config/scarf/worn/unathi,
		/datum/greyscale_config/seifuku/worn = /datum/greyscale_config/seifuku/worn/unathi,
		/datum/greyscale_config/slacks/worn = /datum/greyscale_config/slacks/worn/unathi,
		/datum/greyscale_config/stealth_cloak/worn = /datum/greyscale_config/stealth_cloak/worn/unathi,
		/datum/greyscale_config/stealth_cloak_hood/worn = /datum/greyscale_config/stealth_cloak_hood/worn/unathi,
		/datum/greyscale_config/striped_dress/worn = /datum/greyscale_config/striped_dress/worn/unathi,
		/datum/greyscale_config/sweater/worn = /datum/greyscale_config/sweater/worn/unathi,
		/datum/greyscale_config/tape_piece/worn = /datum/greyscale_config/tape_piece/worn/unathi,
		/datum/greyscale_config/tape_piece/worn/spikes = /datum/greyscale_config/tape_piece/worn/spikes/unathi,
		/datum/greyscale_config/trek/worn = /datum/greyscale_config/trek/worn/unathi,
		/datum/greyscale_config/trenchcoat/worn = /datum/greyscale_config/trenchcoat/worn/unathi,
		/datum/greyscale_config/turtleskirt/worn = /datum/greyscale_config/turtleskirt/worn/unathi,
		/datum/greyscale_config/vape/worn = /datum/greyscale_config/vape/worn/unathi,
		/datum/greyscale_config/winter_coats/worn = /datum/greyscale_config/winter_coats/worn/unathi,
		/datum/greyscale_config/witch_hat/worn = /datum/greyscale_config/witch_hat/worn/unathi,
	)
	var/static/list/sharp_configs = list(
		/datum/greyscale_config/bandana/skull/worn = /datum/greyscale_config/bandana/skull/worn/unathi_sharp,
		/datum/greyscale_config/bandana/striped/worn = /datum/greyscale_config/bandana/striped/worn/unathi_sharp,
		/datum/greyscale_config/bandana/worn = /datum/greyscale_config/bandana/worn/unathi_sharp,
		/datum/greyscale_config/carnival_mask_colored/worn = /datum/greyscale_config/carnival_mask_colored/worn/unathi_sharp,
		/datum/greyscale_config/carnival_mask_feather/worn = /datum/greyscale_config/carnival_mask_feather/worn/unathi_sharp,
		/datum/greyscale_config/carnival_mask_half/worn = /datum/greyscale_config/carnival_mask_half/worn/unathi_sharp,
		/datum/greyscale_config/carnival_mask_triangles/worn = /datum/greyscale_config/carnival_mask_triangles/worn/unathi_sharp,
		/datum/greyscale_config/kitsune/worn = /datum/greyscale_config/kitsune/worn/unathi_sharp,
		/datum/greyscale_config/rebellion_mask/worn = /datum/greyscale_config/rebellion_mask/worn/unathi_sharp,
	)
	var/static/list/digi_configs = list(
		/datum/greyscale_config/buttondown_slacks/worn = /datum/greyscale_config/buttondown_slacks/worn/unathi_digi,
		/datum/greyscale_config/carnival_formal/worn = /datum/greyscale_config/carnival_formal/worn/unathi_digi,
		/datum/greyscale_config/carnival_jacket/worn = /datum/greyscale_config/carnival_jacket/worn/unathi_digi,
		/datum/greyscale_config/eth_tunic/worn = /datum/greyscale_config/eth_tunic/worn/unathi_digi,
		/datum/greyscale_config/football_suit/worn = /datum/greyscale_config/football_suit/worn/unathi_digi,
		/datum/greyscale_config/gi/worn = /datum/greyscale_config/gi/worn/unathi_digi,
		/datum/greyscale_config/jeans/worn = /datum/greyscale_config/jeans/worn/unathi_digi,
		/datum/greyscale_config/jester_suit/worn = /datum/greyscale_config/jester_suit/worn/unathi_digi,
		/datum/greyscale_config/jester_suit_alt/worn = /datum/greyscale_config/jester_suit_alt/worn/unathi_digi,
		/datum/greyscale_config/jumpsuit/prison/worn = /datum/greyscale_config/jumpsuit/prison/worn/unathi_digi,
		/datum/greyscale_config/jumpsuit/worn = /datum/greyscale_config/jumpsuit/worn/unathi_digi,
		/datum/greyscale_config/maid/worn = /datum/greyscale_config/maid/worn/unathi_digi,
		/datum/greyscale_config/slacks/worn = /datum/greyscale_config/slacks/worn/unathi_digi,
		/datum/greyscale_config/tango/worn = /datum/greyscale_config/tango/worn/unathi_digi,
		/datum/greyscale_config/trek/worn = /datum/greyscale_config/trek/worn/unathi_digi,
	)
	if(config_worn)
		var/config
		if(sharp_snout)
			config = sharp_configs[config_worn]
		else if(digitigrade)
			config = digi_configs[config_worn]
		else
			config = normal_configs[config_worn]
		return config && colors ? SSgreyscale.GetColoredIconByType(config, colors) : null
	if(sharp_snout)
		return sharp_sheets[source_icon]
	if(digitigrade)
		return digi_sheets[source_icon]
	return normal_sheets[source_icon]

/datum/greyscale_config/bandana/skull/worn/unathi
	name = "Unathi bandana skull worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask.dmi'

/datum/greyscale_config/bandana/skull/worn/unathi_sharp
	name = "Unathi bandana skull worn sharp"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask_sharp.dmi'

/datum/greyscale_config/bandana/striped/worn/unathi
	name = "Unathi bandana striped worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask.dmi'

/datum/greyscale_config/bandana/striped/worn/unathi_sharp
	name = "Unathi bandana striped worn sharp"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask_sharp.dmi'

/datum/greyscale_config/bandana/worn/unathi
	name = "Unathi bandana worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask.dmi'

/datum/greyscale_config/bandana/worn/unathi_sharp
	name = "Unathi bandana worn sharp"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask_sharp.dmi'

/datum/greyscale_config/beanie/worn/unathi
	name = "Unathi beanie worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/head_beanie.dmi'

/datum/greyscale_config/beret/worn/unathi
	name = "Unathi beret worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/obj_clothing_head_beret.dmi'

/datum/greyscale_config/beret_badge/worn/unathi
	name = "Unathi beret_badge worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/obj_clothing_head_beret.dmi'

/datum/greyscale_config/breathscarf/worn/unathi
	name = "Unathi breathscarf worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_head_masks.dmi'

/datum/greyscale_config/buttondown_shorts/worn/unathi
	name = "Unathi buttondown_shorts worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts.dmi'

/datum/greyscale_config/buttondown_skirt/worn/unathi
	name = "Unathi buttondown_skirt worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts.dmi'

/datum/greyscale_config/buttondown_slacks/worn/unathi
	name = "Unathi buttondown_slacks worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts.dmi'

/datum/greyscale_config/buttondown_slacks/worn/unathi_digi
	name = "Unathi buttondown_slacks worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts_digi.dmi'

/datum/greyscale_config/carnival_dress_corset/worn/unathi
	name = "Unathi carnival_dress_corset worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_under_carnival.dmi'

/datum/greyscale_config/carnival_formal/worn/unathi
	name = "Unathi carnival_formal worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_under_carnival.dmi'

/datum/greyscale_config/carnival_formal/worn/unathi_digi
	name = "Unathi carnival_formal worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_under_carnival_digi.dmi'

/datum/greyscale_config/carnival_jacket/worn/unathi_digi
	name = "Unathi carnival_jacket worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_under_carnival_digi.dmi'

/datum/greyscale_config/carnival_mask_colored/worn/unathi
	name = "Unathi carnival_mask_colored worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival.dmi'

/datum/greyscale_config/carnival_mask_colored/worn/unathi_sharp
	name = "Unathi carnival_mask_colored worn sharp"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival_sharp.dmi'

/datum/greyscale_config/carnival_mask_feather/worn/unathi
	name = "Unathi carnival_mask_feather worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival.dmi'

/datum/greyscale_config/carnival_mask_feather/worn/unathi_sharp
	name = "Unathi carnival_mask_feather worn sharp"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival_sharp.dmi'

/datum/greyscale_config/carnival_mask_half/worn/unathi
	name = "Unathi carnival_mask_half worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival.dmi'

/datum/greyscale_config/carnival_mask_half/worn/unathi_sharp
	name = "Unathi carnival_mask_half worn sharp"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival_sharp.dmi'

/datum/greyscale_config/carnival_mask_triangles/worn/unathi
	name = "Unathi carnival_mask_triangles worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival.dmi'

/datum/greyscale_config/carnival_mask_triangles/worn/unathi_sharp
	name = "Unathi carnival_mask_triangles worn sharp"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_mask_carnival_sharp.dmi'

/datum/greyscale_config/colorable_cloak/worn/unathi
	name = "Unathi colorable_cloak worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_neck.dmi'

/datum/greyscale_config/eth_raincoat/worn/unathi
	name = "Unathi eth_raincoat worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_ethereal.dmi'

/datum/greyscale_config/eth_tunic/worn/unathi
	name = "Unathi eth_tunic worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_ethereal.dmi'

/datum/greyscale_config/eth_tunic/worn/unathi_digi
	name = "Unathi eth_tunic worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_ethereal_digi.dmi'

/datum/greyscale_config/evening_dress/worn/unathi
	name = "Unathi evening_dress worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_dress.dmi'

/datum/greyscale_config/facescarf/worn/unathi
	name = "Unathi facescarf worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask.dmi'

/datum/greyscale_config/fancy_coat/worn/unathi
	name = "Unathi fancy_coat worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_jacket.dmi'

/datum/greyscale_config/fedora/worn/unathi
	name = "Unathi fedora worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/head_hats.dmi'

/datum/greyscale_config/festive_hat/worn/unathi
	name = "Unathi festive_hat worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/head_costume.dmi'

/datum/greyscale_config/football_helmet/worn/unathi
	name = "Unathi football_helmet worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/head_costume.dmi'

/datum/greyscale_config/football_suit/worn/unathi_digi
	name = "Unathi football_suit worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_costume_digi.dmi'

/datum/greyscale_config/gi/worn/unathi_digi
	name = "Unathi gi worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_costume_digi.dmi'

/datum/greyscale_config/hawaiian_shirt/worn/unathi
	name = "Unathi hawaiian_shirt worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_costume.dmi'

/datum/greyscale_config/heck_helmet/worn/unathi
	name = "Unathi heck_helmet worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/head_helmet.dmi'

/datum/greyscale_config/hoodie_pullover/worn/unathi
	name = "Unathi hoodie_pullover worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_wintercoat.dmi'

/datum/greyscale_config/hoodie_pullover_hood/worn/unathi
	name = "Unathi hoodie_pullover_hood worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/head_winterhood.dmi'

/datum/greyscale_config/hoodie_zipup/worn/unathi
	name = "Unathi hoodie_zipup worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_wintercoat.dmi'

/datum/greyscale_config/hoodie_zipup_hood/worn/unathi
	name = "Unathi hoodie_zipup_hood worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/head_winterhood.dmi'

/datum/greyscale_config/infinity_scarf/worn/unathi
	name = "Unathi infinity_scarf worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/neck.dmi'

/datum/greyscale_config/jacket_oversized/worn/unathi
	name = "Unathi jacket_oversized worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_jacket.dmi'

/datum/greyscale_config/jeans/worn/unathi
	name = "Unathi jeans worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts.dmi'

/datum/greyscale_config/jeans/worn/unathi_digi
	name = "Unathi jeans worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts_digi.dmi'

/datum/greyscale_config/jester_suit/worn/unathi
	name = "Unathi jester_suit worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_civilian.dmi'

/datum/greyscale_config/jester_suit/worn/unathi_digi
	name = "Unathi jester_suit worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_civilian_digi.dmi'

/datum/greyscale_config/jester_suit_alt/worn/unathi
	name = "Unathi jester_suit_alt worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_civilian.dmi'

/datum/greyscale_config/jester_suit_alt/worn/unathi_digi
	name = "Unathi jester_suit_alt worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_civilian_digi.dmi'

/datum/greyscale_config/jumpsuit/prison/worn/unathi
	name = "Unathi jumpsuit prison worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_color.dmi'

/datum/greyscale_config/jumpsuit/prison/worn/unathi_digi
	name = "Unathi jumpsuit prison worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_color_digi.dmi'

/datum/greyscale_config/jumpsuit/worn/unathi
	name = "Unathi jumpsuit worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_color.dmi'

/datum/greyscale_config/jumpsuit/worn/unathi_digi
	name = "Unathi jumpsuit worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_color_digi.dmi'

/datum/greyscale_config/kitsune/worn/unathi
	name = "Unathi kitsune worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask.dmi'

/datum/greyscale_config/kitsune/worn/unathi_sharp
	name = "Unathi kitsune worn sharp"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask_sharp.dmi'

/datum/greyscale_config/labcoat/worn/unathi
	name = "Unathi labcoat worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_labcoat.dmi'

/datum/greyscale_config/lizard_hat/worn/unathi
	name = "Unathi lizard_hat worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/head_costume.dmi'

/datum/greyscale_config/maid/worn/unathi
	name = "Unathi maid worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_costume.dmi'

/datum/greyscale_config/maid/worn/unathi_digi
	name = "Unathi maid worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_costume_digi.dmi'

/datum/greyscale_config/mothcoat/worn/unathi
	name = "Unathi mothcoat worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_moth.dmi'

/datum/greyscale_config/mothcoat_winter/worn/unathi
	name = "Unathi mothcoat_winter worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_moth.dmi'

/datum/greyscale_config/plaidskirt/worn/unathi
	name = "Unathi plaidskirt worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_dress.dmi'

/datum/greyscale_config/rebellion_mask/worn/unathi
	name = "Unathi rebellion_mask worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask.dmi'

/datum/greyscale_config/rebellion_mask/worn/unathi_sharp
	name = "Unathi rebellion_mask worn sharp"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask_sharp.dmi'

/datum/greyscale_config/robe_cape/worn/unathi
	name = "Unathi robe_cape worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/neck.dmi'

/datum/greyscale_config/sailor_dress/worn/unathi
	name = "Unathi sailor_dress worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_dress.dmi'

/datum/greyscale_config/scarf/worn/unathi
	name = "Unathi scarf worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/neck.dmi'

/datum/greyscale_config/seifuku/worn/unathi
	name = "Unathi seifuku worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_costume.dmi'

/datum/greyscale_config/slacks/worn/unathi
	name = "Unathi slacks worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts.dmi'

/datum/greyscale_config/slacks/worn/unathi_digi
	name = "Unathi slacks worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_shorts_pants_shirts_digi.dmi'

/datum/greyscale_config/stealth_cloak/worn/unathi
	name = "Unathi stealth_cloak worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_neck.dmi'

/datum/greyscale_config/stealth_cloak_hood/worn/unathi
	name = "Unathi stealth_cloak_hood worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/objects_head_hood.dmi'

/datum/greyscale_config/striped_dress/worn/unathi
	name = "Unathi striped_dress worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_dress.dmi'

/datum/greyscale_config/sweater/worn/unathi
	name = "Unathi sweater worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_jacket.dmi'

/datum/greyscale_config/tango/worn/unathi_digi
	name = "Unathi tango worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_dress_digi.dmi'

/datum/greyscale_config/tape_piece/worn/spikes/unathi
	name = "Unathi tape_piece worn spikes"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/obj_tapes.dmi'

/datum/greyscale_config/tape_piece/worn/unathi
	name = "Unathi tape_piece worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/obj_tapes.dmi'

/datum/greyscale_config/trek/worn/unathi
	name = "Unathi trek worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_trek.dmi'

/datum/greyscale_config/trek/worn/unathi_digi
	name = "Unathi trek worn digi"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_trek_digi.dmi'

/datum/greyscale_config/trenchcoat/worn/unathi
	name = "Unathi trenchcoat worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_jacket.dmi'

/datum/greyscale_config/turtleskirt/worn/unathi
	name = "Unathi turtleskirt worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/under_dress.dmi'

/datum/greyscale_config/vape/worn/unathi
	name = "Unathi vape worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/mask.dmi'

/datum/greyscale_config/winter_coats/worn/unathi
	name = "Unathi winter_coats worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/suits_wintercoat.dmi'

/datum/greyscale_config/witch_hat/worn/unathi
	name = "Unathi witch_hat worn"
	icon_file = 'modular_bandastation/species/icons/unathi/clothing/head_wizard.dmi'
