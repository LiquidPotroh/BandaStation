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
	var/list/original_language_choices
	var/species_choices_overridden = FALSE

/datum/unit_test/unathi_preferences/Destroy()
	. = ..()
	if(species_choices_overridden)
		var/datum/preference/choiced/species/preference = GLOB.preference_entries[/datum/preference/choiced/species]
		preference.cached_values = original_species_choices
		var/datum/preference/choiced/language/language = GLOB.preference_entries[/datum/preference/choiced/language]
		language.cached_values = original_language_choices
	original_species_choices = null
	original_language_choices = null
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
		var/datum/preference/choiced/language/language = GLOB.preference_entries[/datum/preference/choiced/language]
		original_language_choices = language.cached_values
		var/list/language_choices = language.get_choices()
		language.cached_values = language_choices.Copy() | /datum/language/draconic::name
		species_choices_overridden = TRUE
	if(!mock_client)
		mock_client = allocate(/datum/client_interface)
		mock_client.donator_level = DONATOR_TIER_5
	var/datum/preferences/preferences = allocate(/datum/preferences/unathi_test, mock_client)
	test_save_paths |= preferences.path
	return preferences

/// Check that legacy character slots migrate before preferences are deserialized.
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
		"language" = "Draconic",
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
	saved["version"] = 53
	saved["randomise"] = list("feature_lizard_horns" = RANDOM_ANTAG_ONLY)
	var/list/second_slot = deep_copy_list(saved)
	preferences.savefile.set_entry("character2", second_slot)
	preferences.savefile.set_entry("version", 53)
	preferences.savefile.set_entry("key_bindings", list("roar" = list("G"), "roar_u" = list("G", "H")))
	preferences.savefile.save()
	preferences = make_preferences(mock_client)
	saved = preferences.savefile.get_entry("character1")
	second_slot = preferences.savefile.get_entry("character2")
	TEST_ASSERT(preferences.load_character(1), "Loading an existing lizard slot failed.")
	for(var/key in legacy)
		var/new_key = replacetext(key, "feature_lizard_", "feature_unathi_")
		var/expected_value = legacy[key]
		if(key == "species")
			expected_value = SPECIES_UNATHI
		else if(key == "language")
			expected_value = /datum/language/draconic::name
		var/datum/preference/entry = GLOB.preference_entries_by_key[new_key]
		TEST_ASSERT_EQUAL(entry.serialize(preferences.read_preference(entry.type)), expected_value, "Legacy selection [key] changed on load.")
		if(new_key != key)
			TEST_ASSERT(!(key in saved), "Old key [key] remains in the save.")
	TEST_ASSERT_EQUAL(saved["version"], 54, "Active character did not advance to the new version.")
	TEST_ASSERT_EQUAL(second_slot["version"], 54, "Inactive character did not advance to the new version.")
	TEST_ASSERT_EQUAL(second_slot["species"], SPECIES_UNATHI, "Inactive character's species was not migrated.")
	TEST_ASSERT_EQUAL(second_slot["language"], /datum/language/draconic::name, "Inactive character's language was not migrated.")
	TEST_ASSERT_EQUAL(preferences.randomise["feature_unathi_horns"], RANDOM_ANTAG_ONLY, "Randomization setting was lost.")
	TEST_ASSERT(!("feature_lizard_horns" in preferences.randomise), "Old randomization key still registered.")
	TEST_ASSERT_EQUAL(length(preferences.key_bindings["roar"]), 2, "Merged roar lost or duplicated a saved hotkey.")
	TEST_ASSERT(!("roar_u" in preferences.key_bindings), "The old keybinding was not migrated.")
	TEST_ASSERT_EQUAL(GLOB.language_types_by_name[saved["language"]], /datum/language/draconic, "The new name does not resolve to the original language.")
	for(var/key in list("feature_unathi_crest", "feature_unathi_markings"))
		var/datum/preference/entry = GLOB.preference_entries_by_key[key]
		TEST_ASSERT_EQUAL(preferences.read_preference(entry.type), SPRITE_ACCESSORY_NONE, "An old character acquired a new layer.")
	for(var/key in list(FEATURE_UNATHI_HORNS_COLOR, FEATURE_UNATHI_FRILLS_COLOR, FEATURE_UNATHI_BODY_COLOR))
		var/datum/preference/entry = GLOB.preference_entries_by_key[key]
		TEST_ASSERT_EQUAL(preferences.read_preference(entry.type), legacy["feature_mcolor"], "An old character lost its inherited colour.")

/datum/unit_test/unathi_emotes/Run()
	var/mob/living/carbon/human/consistent/unathi = allocate(/mob/living/carbon/human/consistent)
	var/mob/living/carbon/human/consistent/human = allocate(/mob/living/carbon/human/consistent)
	unathi.dna.features[FEATURE_TAIL_LIZARD] = "Smooth"
	unathi.set_species(/datum/species/unathi)
	for(var/key in list("hiss_u", "threat", "rumble", "whip", "whip_l"))
		var/datum/emote/emote = get_available_emote(unathi, key)
		TEST_ASSERT_NOTNULL(emote, "Cannot use [key] in the emote panel.")
		TEST_ASSERT_NULL(get_available_emote(human, key), "A human could use [key].")
		TEST_ASSERT(emote.get_sound(unathi), "Missing sound for [key].")
		TEST_ASSERT(unathi.emote(key, intentional = TRUE), "Could not dispatch [key].")
	var/datum/emote/roar = get_available_emote(unathi, "roar")
	TEST_ASSERT_NOTNULL(roar, "Unathi could not use the merged roar.")
	TEST_ASSERT_EQUAL(roar.type, /datum/emote/living/carbon/human/unathi/roar, "Unathi received the ordinary scream instead of Paradise's roar.")
	TEST_ASSERT_EQUAL(roar.manual_specific_emote_audio_cooldown, /datum/emote/living/carbon/human/screech/roar::manual_specific_emote_audio_cooldown, "Unathi roar cooldown differs from the common roar.")
	TEST_ASSERT(istype(get_available_emote(human, "roar"), /datum/emote/living/carbon/human/screech/roar), "Ordinary humans lost their original roar.")
	TEST_ASSERT(unathi.emote("roar", intentional = TRUE), "Could not dispatch the merged roar command.")
	TEST_ASSERT(!unathi.emote("roars", intentional = TRUE), "The third-person alias bypassed the roar cooldown.")
	TEST_ASSERT_NULL(GLOB.emote_list["roar_u"], "Obsolete roar command still registered.")
	TEST_ASSERT_NULL(GLOB.keybindings_by_name["roar_u"], "A redundant Unathi roar keybinding remains.")
	human.set_species(/datum/species/unathi/ashwalker)
	TEST_ASSERT(istype(get_available_emote(human, "roar"), /datum/emote/living/carbon/human/screech/roar), "An ash walker lost its original roar.")
	var/obj/item/organ/tail/tail = unathi.get_organ_slot(ORGAN_SLOT_EXTERNAL_TAIL)
	tail.Remove(unathi)
	qdel(tail)
	TEST_ASSERT(!get_available_emote(unathi, "whip") && !get_available_emote(unathi, "whip_l"), "A missing tail could strike the floor.")
