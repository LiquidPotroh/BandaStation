/// Crest details follow the parent style and keep their own dye on a severed head.
/datum/bodypart_overlay/simple/body_marking/unathi
	applies_to = list(/obj/item/bodypart/head)
	offset_location = UPPER_BODY
	/// Only beads and webbed styles have a second mask.
	var/is_detail = FALSE
	/// Snout markings remain visible under hair-covering caps.
	var/hide_flags = HIDEHAIR

/datum/bodypart_overlay/simple/body_marking/unathi/set_appearance(name, set_color)
	..()
	if(!is_detail || icon_state == SPRITE_ACCESSORY_NONE)
		return
	icon_state = icon_exists(icon, "[icon_state]_detail_head") ? "[icon_state]_detail" : SPRITE_ACCESSORY_NONE

/datum/bodypart_overlay/simple/body_marking/unathi/can_draw_on_bodypart(obj/item/bodypart/bodypart_owner, mob/living/carbon/owner)
	return ..() && !(owner?.obscured_slots & hide_flags) && !bodypart_owner.wearing_expedition_helmet(SPECIES_LIZARD)

/datum/bodypart_overlay/simple/body_marking/unathi/crest
	dna_feature_key = FEATURE_UNATHI_CREST
	dna_color_feature_key = FEATURE_UNATHI_CREST_COLOR

/datum/bodypart_overlay/simple/body_marking/unathi/crest/detail
	is_detail = TRUE
	dna_color_feature_key = FEATURE_UNATHI_CREST_DETAIL_COLOR

/datum/bodypart_overlay/simple/body_marking/unathi/markings
	dna_feature_key = FEATURE_UNATHI_MARKINGS
	dna_color_feature_key = FEATURE_UNATHI_MARKINGS_COLOR
	hide_flags = HIDESNOUT
	/// Resolved when the accessory changes; only some markings need to inspect the snout.
	var/round_marking_state
	var/sharp_marking_state

/datum/bodypart_overlay/simple/body_marking/unathi/markings/set_appearance(name, set_color)
	var/previous_icon = icon
	var/previous_state = icon_state
	..()
	if(icon == previous_icon && icon_state == previous_state)
		return
	round_marking_state = "[icon_state]_head"
	sharp_marking_state = null
	if(icon_state != SPRITE_ACCESSORY_NONE && icon_exists(icon, "[icon_state]_sharp_head"))
		sharp_marking_state = "[icon_state]_sharp_head"

/// Select the matching Paradise mask from the actual snout, including after an organ change.
/datum/bodypart_overlay/simple/body_marking/unathi/markings/proc/marking_state(obj/item/bodypart/limb)
	if(sharp_marking_state)
		var/datum/bodypart_overlay/mutant/snout/snout = locate() in limb.bodypart_overlays
		switch(snout?.sprite_datum?.icon_state)
			if("sharp", "sharplight")
				return sharp_marking_state
	return round_marking_state

/datum/bodypart_overlay/simple/body_marking/unathi/markings/get_image(obj/item/bodypart/limb, layer_index, layer_real)
	return mutable_appearance(icon, marking_state(limb), layer = layer_real)

/datum/bodypart_overlay/simple/body_marking/unathi/markings/icon_render_key(obj/item/bodypart/limb)
	. = ..()
	. += marking_state(limb)
