/// Use the real preferences constructor and JSON storage without touching player save directories.
/datum/preferences/unathi_test/load_path(ckey, filename = "preferences.json")
	path = "data/unathi_tests/[ckey]-[filename]"

/datum/preferences/unathi_test/Destroy(force)
	// Mock clients are allocated separately; release both sides before the garbage collector runs.
	if(parent?.prefs == src)
		parent.prefs = null
	parent = null
	return ..()

/datum/unit_test/unathi_preferences
	var/list/test_save_paths = list()
	var/list/original_species_choices
	var/species_choices_overridden = FALSE

/datum/unit_test/unathi_preferences/Destroy()
	. = ..()
	if(species_choices_overridden)
		var/datum/preference/choiced/species/preference = GLOB.preference_entries[/datum/preference/choiced/species]
		preference.cached_values = original_species_choices
	original_species_choices = null
	for(var/test_path in test_save_paths)
		fdel(test_path)
		fdel(PREFS_BACKUP_PATH(test_path))
	test_save_paths = null

/datum/unit_test/unathi_preferences/proc/make_preferences(datum/client_interface/mock_client)
	if(!species_choices_overridden)
		// CI has a human-only server config; fixture coverage must not depend on the local allowlist.
		var/datum/preference/choiced/species/preference = GLOB.preference_entries[/datum/preference/choiced/species]
		original_species_choices = preference.cached_values
		var/list/species_choices = preference.get_choices()
		preference.cached_values = species_choices.Copy()
		for(var/species_id in GLOB.species_list)
			preference.cached_values |= GLOB.species_list[species_id]
		species_choices_overridden = TRUE
	if(!mock_client)
		mock_client = allocate(/datum/client_interface)
		mock_client.donator_level = DONATOR_TIER_5
	var/datum/preferences/preferences = allocate(/datum/preferences/unathi_test, mock_client)
	test_save_paths |= preferences.path
	return preferences

/// Load an old slot with no Unathi-specific fields, then persist separate colours and layers.
/datum/unit_test/unathi_preferences/Run()
	var/datum/client_interface/mock_client = allocate(/datum/client_interface)
	var/datum/preferences/preferences = make_preferences(mock_client)
	TEST_ASSERT(preferences.save_character(), "Could not prepare the legacy slot.")
	var/list/saved = preferences.get_save_data_for_savefile_identifier(PREFERENCE_CHARACTER)
	for(var/key in saved.Copy())
		if(findtext(key, "unathi_"))
			saved -= key
	var/list/legacy = list(
		"species" = "lizard",
		"sierra_social" = "unathi_kharsi",
		"feature_lizard_horns" = "Left Broken",
		"feature_lizard_snout" = "Sharp + Light",
		"feature_lizard_frills" = "Cobrahood",
		"feature_lizard_body_markings" = "Dark Tiger Body",
		"feature_lizard_tail" = "Light Tiger",
		"feature_lizard_spines" = "Long + Membrane",
		"feature_lizard_legs" = "Digitigrade Legs",
		"feature_mcolor" = "#427051",
	)
	for(var/key in legacy)
		saved[key] = legacy[key]
	TEST_ASSERT(preferences.load_character(), "Loading an existing lizard slot failed.")
	for(var/key in legacy)
		var/datum/preference/entry = GLOB.preference_entries_by_key[key]
		TEST_ASSERT_EQUAL(entry.serialize(preferences.read_preference(entry.type)), legacy[key], "Legacy selection [key] changed on load.")
	for(var/key in list("feature_unathi_crest", "feature_unathi_markings"))
		var/datum/preference/entry = GLOB.preference_entries_by_key[key]
		TEST_ASSERT_EQUAL(preferences.read_preference(entry.type), SPRITE_ACCESSORY_NONE, "An old character acquired a new layer.")
	for(var/key in list(FEATURE_UNATHI_HORNS_COLOR, FEATURE_UNATHI_FRILLS_COLOR, FEATURE_UNATHI_BODY_COLOR))
		var/datum/preference/entry = GLOB.preference_entries_by_key[key]
		TEST_ASSERT_EQUAL(preferences.read_preference(entry.type), legacy["feature_mcolor"], "An old character lost its inherited colour.")

	TEST_ASSERT_NULL(GLOB.preference_entries_by_key["feature_unathi_facial"], "Duplicate facial accessory selector.")
	saved["feature_unathi_facial"] = "Long Webbed Frills"
	TEST_ASSERT(preferences.load_character(), "Could not load a slot with two previous selectors.")
	TEST_ASSERT_EQUAL(preferences.read_preference(/datum/preference/choiced/species_feature/lizard_frills), "Cobrahood", "A legacy collar was overwritten.")
	saved["feature_unathi_facial"] = "Long Webbed Frills"
	saved["unathi_facial_color"] = "#889955"
	saved["feature_lizard_frills"] = SPRITE_ACCESSORY_NONE
	TEST_ASSERT(preferences.load_character(), "Could not import an old facial choice.")
	TEST_ASSERT_EQUAL(preferences.read_preference(/datum/preference/choiced/species_feature/lizard_frills), "Simple", "Lost the matching Paradise frill.")
	TEST_ASSERT_EQUAL(preferences.read_preference(/datum/preference/color/unathi/frills), "#889955", "Lost the frill colour.")
	TEST_ASSERT_NULL(saved["feature_unathi_facial"], "The obsolete selector may reappear after choosing None.")

	var/list/changes = list(
		"feature_mcolor" = "#000000",
		"feature_unathi_crest" = "Cobra Hood",
		"feature_lizard_frills" = "Side Frills",
		"feature_unathi_markings" = "Tiger Head and Face",
		"feature_lizard_body_markings" = "Unathi Banded",
		FEATURE_UNATHI_HORNS_COLOR = "#223344",
		FEATURE_UNATHI_FRILLS_COLOR = "#334455",
		FEATURE_UNATHI_BODY_COLOR = "#445566",
		FEATURE_UNATHI_MARKINGS_COLOR = "#556677",
		FEATURE_UNATHI_CREST_COLOR = "#667788",
		FEATURE_UNATHI_CREST_DETAIL_COLOR = "#778899",
		FEATURE_UNATHI_FACIAL_DETAIL_COLOR = "#998855",
	)
	for(var/key in changes)
		TEST_ASSERT(preferences.update_preference(GLOB.preference_entries_by_key[key], changes[key]), "Cannot set [key].")
	TEST_ASSERT(preferences.save_character() && preferences.save_preferences(), "Failed to flush the Unathi slot.")
	var/datum/preferences/reloaded = make_preferences(mock_client)
	var/mob/living/carbon/human/dummy/consistent/preview = allocate(/mob/living/carbon/human/dummy/consistent)
	reloaded.apply_prefs_to(preview)
	TEST_ASSERT_EQUAL(preview.dna.species.type, /datum/species/unathi, "Unathi failed to spawn from the old identifier.")
	TEST_ASSERT_EQUAL(reloaded.read_preference(/datum/preference/choiced/sierra_background/social), "unathi_kharsi", "Clan lost on save.")
	TEST_ASSERT_EQUAL(preview.dna.features[FEATURE_HORNS], "Left Broken", "The crest replaced existing horns.")
	TEST_ASSERT_EQUAL(preview.dna.features[FEATURE_TAIL_LIZARD], "Light Tiger", "The tail changed.")
	var/list/expected = list()
	for(var/key in changes)
		var/datum/preference/entry = GLOB.preference_entries_by_key[key]
		TEST_ASSERT_EQUAL(reloaded.read_preference(entry.type), changes[key], "New selection [key] changed on disk.")
		var/feature = key
		if(istype(entry, /datum/preference/choiced/species_feature))
			var/datum/preference/choiced/species_feature/choice = entry
			feature = choice.feature_key
		else if(key == "feature_mcolor")
			feature = FEATURE_MUTANT_COLOR
		expected[feature] = changes[key]
		TEST_ASSERT_EQUAL(preview.dna.features[feature], changes[key], "Preview did not receive [key].")
	preview.dna.unique_features = preview.dna.generate_unique_features()
	for(var/block_type in GLOB.dna_feature_blocks)
		var/datum/dna_block/feature/block = GLOB.dna_feature_blocks[block_type]
		if(!(block.feature_key in expected))
			continue
		preview.dna.features[block.feature_key] = null
		block.apply_to_mob(preview, preview.dna.unique_features)
		TEST_ASSERT_EQUAL(preview.dna.features[block.feature_key], expected[block.feature_key], "DNA round trip failed for [block.feature_key].")
		expected -= block.feature_key
	TEST_ASSERT(!length(expected), "Missing Unathi DNA blocks.")
	TEST_ASSERT(reloaded.update_preference(GLOB.preference_entries[/datum/preference/choiced/species], SPECIES_MOTH), "Could not switch species.")
	var/datum/preference/color/mutant_color/colour = GLOB.preference_entries[/datum/preference/color/mutant_color]
	TEST_ASSERT(!colour.is_valid("#000000", reloaded), "Other species lost their colour restriction.")

/// Bilingual uses names, while native speech and upbringing use type paths.
/datum/unit_test/unathi_language/Run()
	var/datum/preference/choiced/language/language = allocate(/datum/preference/choiced/language)
	language.cached_values = list("Random", /datum/language/draconic::name)
	var/list/old_slot = list("language" = "Draconic")
	var/value = language.read(old_slot)
	TEST_ASSERT_EQUAL(language.deserialize("Синтаунати"), value, "A test slot lost its Bilingual selection.")
	TEST_ASSERT_EQUAL(value, "Синта'унати", "A legacy Bilingual slot fell back to Random.")
	TEST_ASSERT_EQUAL(GLOB.language_types_by_name[value], /datum/language/draconic, "The new name does not resolve to the original language.")
	TEST_ASSERT(language.write(old_slot, value), "Could not save the new language name.")
	TEST_ASSERT_EQUAL(language.read(old_slot), value, "The new language name did not survive reloading.")
	TEST_ASSERT_EQUAL(language.deserialize("unknown_language"), "Random", "An invalid language bypassed validation.")

/datum/unit_test/unathi_emotes/Run()
	var/mob/living/carbon/human/consistent/unathi = allocate(/mob/living/carbon/human/consistent)
	var/mob/living/carbon/human/consistent/human = allocate(/mob/living/carbon/human/consistent)
	unathi.dna.features[FEATURE_TAIL_LIZARD] = "Smooth"
	unathi.set_species(/datum/species/unathi)
	for(var/key in list("hiss_u", "threat", "rumble", "whip", "whip_l"))
		TEST_ASSERT_EQUAL(length(GLOB.emote_list[key]), 1, "Duplicate or missing Unathi emote [key].")
		var/datum/emote/emote = get_available_emote(unathi, key)
		TEST_ASSERT_NOTNULL(emote, "Cannot use [key] in the emote panel.")
		TEST_ASSERT_NULL(get_available_emote(human, key), "A human could use [key].")
		TEST_ASSERT(emote.get_sound(unathi), "Missing sound for [key].")
		TEST_ASSERT(findtext(emote.select_param(unathi, "Test Target"), "Test Target"), "Lost target of [key].")
		TEST_ASSERT(unathi.emote(key, intentional = TRUE), "Could not dispatch [key].")
	for(var/key in list("hiss", "roar", "laugh"))
		TEST_ASSERT(get_available_emote(human, key) && get_available_emote(unathi, key), "Common [key] became inaccessible.")
	var/datum/emote/roar = get_available_emote(unathi, "roar")
	TEST_ASSERT_NOTNULL(roar, "Unathi could not use the merged roar.")
	TEST_ASSERT_EQUAL(roar.type, /datum/emote/living/carbon/human/unathi/roar, "Unathi received the ordinary scream instead of Paradise's roar.")
	TEST_ASSERT_EQUAL(roar.key, "roar", "Unathi roar still has a separate panel entry.")
	TEST_ASSERT_EQUAL(get_available_emote(unathi, "roars"), roar, "The third-person alias selected the wrong roar.")
	TEST_ASSERT(roar.get_sound(unathi) in list('sound/mobs/humanoids/unathi/roar.ogg', 'sound/mobs/humanoids/unathi/roar2.ogg', 'sound/mobs/humanoids/unathi/roar3.ogg'), "Unathi roar selected the wrong sound.")
	TEST_ASSERT_EQUAL(roar.manual_specific_emote_audio_cooldown, /datum/emote/living/carbon/human/screech/roar::manual_specific_emote_audio_cooldown, "Unathi roar cooldown differs from the common roar.")
	TEST_ASSERT(istype(get_available_emote(human, "roar"), /datum/emote/living/carbon/human/screech/roar), "Ordinary humans lost their original roar.")
	TEST_ASSERT_NULL(get_available_emote(human, "roar_u"), "A human could use the legacy Unathi roar alias.")
	TEST_ASSERT(unathi.emote("roar", intentional = TRUE), "Could not dispatch the merged roar command.")
	TEST_ASSERT(!unathi.emote("roars", intentional = TRUE), "The third-person alias bypassed the roar cooldown.")
	TEST_ASSERT_NULL(GLOB.emote_list["roar_u"], "Obsolete roar command still registered.")
	TEST_ASSERT_NULL(GLOB.emote_list["roars_u"], "Obsolete third-person roar command still registered.")
	TEST_ASSERT_NULL(GLOB.keybindings_by_name["roar_u"], "A redundant Unathi roar keybinding remains.")
	var/list/migrated_keys = sanitize_keybindings(list("roar" = list("G"), "roar_u" = list("G", "H")))
	TEST_ASSERT_EQUAL(length(migrated_keys["roar"]), 2, "Merged roar lost or duplicated a saved hotkey.")
	TEST_ASSERT(!("roar_u" in migrated_keys), "The old keybinding was not migrated.")
	human.set_species(/datum/species/unathi/ashwalker)
	TEST_ASSERT(istype(get_available_emote(human, "roar"), /datum/emote/living/carbon/human/screech/roar), "An ash walker lost its original roar.")
	for(var/key in list("hiss_u", "roar_u", "threat", "rumble", "whip", "whip_l"))
		TEST_ASSERT_NULL(get_available_emote(human, key), "An ash walker gained the Unathi-only [key] emote.")
	var/obj/item/organ/tail/tail = unathi.get_organ_slot(ORGAN_SLOT_EXTERNAL_TAIL)
	tail.Remove(unathi)
	qdel(tail)
	TEST_ASSERT(!get_available_emote(unathi, "whip") && !get_available_emote(unathi, "whip_l"), "A missing tail could strike the floor.")

/// Check the combined frill catalogue and the original Primera tail choices.
/datum/unit_test/unathi_sprites/Run()
	for(var/feature in list(FEATURE_UNATHI_CREST, FEATURE_UNATHI_MARKINGS))
		var/list/choices = SSaccessories.feature_list[feature]
		TEST_ASSERT(SPRITE_ACCESSORY_NONE in choices, "No blank choice for [feature].")
		for(var/choice in choices)
			var/datum/sprite_accessory/accessory = choices[choice]
			if(accessory.icon_state == SPRITE_ACCESSORY_NONE)
				continue
			TEST_ASSERT(icon_exists(accessory.icon, "[accessory.icon_state]_head"), "Missing [feature] sprite for [choice].")
	var/list/frills = SSaccessories.feature_list[FEATURE_FRILLS]
	var/list/seen = list()
	for(var/choice in frills)
		if(choice == SPRITE_ACCESSORY_NONE)
			continue
		var/datum/sprite_accessory/frill = frills[choice]
		var/state = "m_frills_[frill.icon_state]_ADJ"
		TEST_ASSERT(icon_exists(frill.icon, state), "Missing [choice] frills.")
		TEST_ASSERT(!(state in seen), "Duplicate frill [choice].")
		seen += state
	for(var/choice in list("Simple", "Short", "Aquatic", "Big", "Neck", "Neck Full"))
		var/datum/sprite_accessory/frill = frills[choice]
		TEST_ASSERT_NOTNULL(frill, "Lost legacy [choice] frills.")
		TEST_ASSERT_EQUAL(frill.icon, 'icons/mob/human/species/unathi/facial.dmi', "Missing Paradise sprite for [choice].")
		TEST_ASSERT(icon_exists(frill.icon, "m_frills_[frill.icon_state]_FRONT"), "Missing [choice] webbing.")
	var/datum/preference/choiced/species_feature/lizard_tail/tail = GLOB.preference_entries_by_key["feature_lizard_tail"]
	var/list/replacements = list("Unathi Smooth" = "Smooth", "Unathi Tiger" = "Dark Tiger", "Unathi Spikes" = "Spikes")
	for(var/choice in replacements)
		TEST_ASSERT(!(choice in tail.get_choices()), "Duplicate tail [choice] is selectable.")
		TEST_ASSERT_EQUAL(tail.deserialize(choice), replacements[choice], "No fallback for [choice].")

/// Verify that each hand is drawn above its base sprite, without moving the sleeve pattern above clothing.
/datum/unit_test/unathi_hand_markings/Run()
	var/mob/living/carbon/human/dummy/consistent/unathi = allocate(/mob/living/carbon/human/dummy/consistent)
	unathi.dna.features[FEATURE_LIZARD_MARKINGS] = "Unathi Points"
	unathi.dna.features[FEATURE_UNATHI_BODY_COLOR] = "#ee8877"
	unathi.set_species(/datum/species/unathi)
	for(var/zone in list(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM))
		var/obj/item/bodypart/arm/arm = unathi.get_bodypart(zone)
		var/datum/bodypart_overlay/simple/body_marking/lizard/marking = locate() in arm.bodypart_overlays
		TEST_ASSERT_NOTNULL(marking, "Missing marking on [zone].")
		var/arm_visible = FALSE
		var/hand_visible = FALSE
		for(var/image/part as anything in marking.get_all_overlays(arm))
			if(part.icon_state == "unathi_points_[zone]" && part.layer == -BODY_ADJ_LAYER)
				arm_visible = TRUE
			if(part.icon_state == "unathi_points_[arm.aux_zone]" && part.layer > -arm.aux_layer && part.layer < -GLOVES_LAYER)
				hand_visible = TRUE
		TEST_ASSERT(arm_visible && hand_visible, "Incorrect hand or sleeve layer on [zone].")

/// Optional masks should affect the limb cache only when they are actually visible.
/datum/unit_test/unathi_head_overlay_cache/Run()
	var/mob/living/carbon/human/dummy/consistent/unathi = allocate(/mob/living/carbon/human/dummy/consistent)
	unathi.dna.features[FEATURE_SNOUT] = "Round"
	unathi.dna.features[FEATURE_FRILLS] = "Simple"
	unathi.dna.features[FEATURE_UNATHI_MARKINGS] = "Tiger Head and Face"
	unathi.set_species(/datum/species/unathi)
	var/obj/item/bodypart/head/head = unathi.get_bodypart(BODY_ZONE_HEAD)
	var/datum/bodypart_overlay/mutant/snout/snout = locate() in head.bodypart_overlays
	var/datum/bodypart_overlay/mutant/frills/frills = locate() in head.bodypart_overlays
	var/datum/bodypart_overlay/simple/body_marking/unathi/markings/markings = locate() in head.bodypart_overlays
	TEST_ASSERT_NOTNULL(snout, "Missing snout.")
	TEST_ASSERT_NOTNULL(frills, "Missing frills.")
	TEST_ASSERT_NOTNULL(markings, "Missing face markings.")

	TEST_ASSERT_EQUAL(markings.marking_state(head), "tigerface_head", "The round snout mask was not selected.")
	var/round_key = jointext(markings.icon_render_key(head), ",")
	snout.set_appearance(/datum/sprite_accessory/snouts/sharp)
	TEST_ASSERT_EQUAL(markings.marking_state(head), "tigerface_sharp_head", "Changing the snout did not change the mask.")
	TEST_ASSERT_NOTEQUAL(jointext(markings.icon_render_key(head), ","), round_key, "The sharp snout reused the round mask cache key.")
	markings.set_appearance("Tiger Head", "#abcdef")
	TEST_ASSERT_EQUAL(markings.marking_state(head), "tigerhead_head", "A different marking retained the old sharp mask.")
	markings.set_appearance("Tiger Head and Face", "#fedcba")
	TEST_ASSERT_EQUAL(markings.marking_state(head), "tigerface_sharp_head", "Switching back did not restore the sharp mask.")

	frills.set_appearance(/datum/sprite_accessory/frills/longspines)
	frills.webbing_color = "#112233"
	var/no_detail_key = jointext(frills.icon_render_key(head), ",")
	frills.webbing_color = "#445566"
	TEST_ASSERT_EQUAL(jointext(frills.icon_render_key(head), ","), no_detail_key, "An invisible detail invalidated the cache.")
	frills.set_appearance(/datum/sprite_accessory/frills/simple)
	var/detail_key = jointext(frills.icon_render_key(head), ",")
	frills.webbing_color = "#778899"
	TEST_ASSERT_NOTEQUAL(jointext(frills.icon_render_key(head), ","), detail_key, "A visible detail reused the old cache key.")
	frills.dye_color = "#aabbcc"
	var/dyed_key = jointext(frills.icon_render_key(head), ",")
	frills.webbing_color = "#ddeeff"
	TEST_ASSERT_EQUAL(jointext(frills.icon_render_key(head), ","), dyed_key, "A detail hidden by dye invalidated the cache.")
	frills.set_appearance_from_name(SPRITE_ACCESSORY_NONE)
	TEST_ASSERT(!frills.can_draw_on_bodypart(head, unathi), "Empty frills still generate a cache key and overlays.")
