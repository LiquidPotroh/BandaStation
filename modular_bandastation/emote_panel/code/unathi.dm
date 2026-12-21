/obj/item/organ/tongue/lizard
	emote_sounds = list(
		/datum/emote/living/scream::key = list(
			MALE = list(
				'modular_bandastation/emote_panel/audio/unathi/m_u_scream.ogg',
				'modular_bandastation/emote_panel/audio/unathi/m_u_scream2.ogg',
			),
			FEMALE = list(
				'modular_bandastation/emote_panel/audio/unathi/f_u_scream.ogg',
				'modular_bandastation/emote_panel/audio/unathi/f_u_scream2.ogg',
			),
		),
		/datum/emote/living/laugh::key = list(
			MALE = 'modular_bandastation/emote_panel/audio/unathi/laugh_male_1.ogg',
			FEMALE = 'modular_bandastation/emote_panel/audio/unathi/laugh_female_1.ogg',
		),
		/datum/emote/living/sneeze::key = list(
			MALE = 'modular_bandastation/emote_panel/audio/unathi/m_u_sneeze.ogg',
			FEMALE = 'modular_bandastation/emote_panel/audio/unathi/f_u_sneeze.ogg',
		),
		/datum/emote/living/carbon/hiss::key = 'sound/mobs/humanoids/lizard/lizard_hiss.ogg',
		/datum/emote/living/deathgasp::key = 'sound/mobs/humanoids/lizard/deathsound.ogg',
		/datum/emote/living/carbon/cry::key = list(
			FEMALE = list(
				'sound/mobs/humanoids/human/cry/female_cry1.ogg',
				'sound/mobs/humanoids/human/cry/female_cry2.ogg',
				'modular_bandastation/emote_panel/audio/human/female/cry_female_1.ogg',
				'modular_bandastation/emote_panel/audio/human/female/cry_female_2.ogg',
				'modular_bandastation/emote_panel/audio/human/female/cry_female_3.ogg',
			),
			MALE = list(
				'sound/mobs/humanoids/human/cry/male_cry1.ogg',
				'sound/mobs/humanoids/human/cry/male_cry2.ogg',
				'sound/mobs/humanoids/human/cry/male_cry3.ogg',
				'modular_bandastation/emote_panel/audio/human/male/cry_male_1.ogg',
				'modular_bandastation/emote_panel/audio/human/male/cry_male_2.ogg',
			),
		),
	)

/obj/item/organ/tongue/lizard/on_mob_insert(mob/living/carbon/receiver, special, movement_flags)
	. = ..()
	RegisterSignal(receiver, COMSIG_LIVING_SEND_SPEECH, PROC_REF(play_unathi_speech_sound))

/obj/item/organ/tongue/lizard/on_mob_remove(mob/living/carbon/organ_owner, special, movement_flags)
	UnregisterSignal(organ_owner, COMSIG_LIVING_SEND_SPEECH)
	return ..()

/obj/item/organ/tongue/lizard/proc/play_unathi_speech_sound(mob/living/speaker, list/listeners, list/message_mods, message_range, atom/speech_origin)
	SIGNAL_HANDLER
	if(speaker != speech_origin || message_range <= WHISPER_RANGE || message_range == INFINITY)
		return
	if(message_mods?[WHISPER_MODE] || message_mods?[MODE_CUSTOM_SAY_ERASE_INPUT] || HAS_TRAIT(speaker, TRAIT_SIGN_LANG) || HAS_TRAIT(speaker, TRAIT_UNKNOWN_VOICE))
		return
	if(!length(listeners) || !prob(33))
		return
	var/turf/source_turf = get_turf(speaker)
	if(!source_turf)
		return
	var/sound/blip
	for(var/mob/listener in listeners)
		if(!listener.client)
			continue
		// Use one sample per utterance, only allocating it if a player can receive sound.
		if(!blip)
			blip = sound(pick(
				'modular_bandastation/emote_panel/audio/unathi/unathitalk.mp3',
				'modular_bandastation/emote_panel/audio/unathi/unathitalk2.mp3',
				'modular_bandastation/emote_panel/audio/unathi/unathitalk4.mp3',
			))
		listener.playsound_local(source_turf, vol = 30, sound_to_use = blip, max_distance = message_range, volume_preference = /datum/preference/numeric/volume/sound_tts_volume)

/// Paradise SS220 Unathi emotes. The common hiss and roar keep their own commands.
/datum/emote/living/carbon/human/unathi
	abstract_type = /datum/emote/living/carbon/human/unathi
	emote_type = EMOTE_AUDIBLE
	affected_by_pitch = FALSE
	manual_specific_emote_audio_cooldown = 15 SECONDS

/datum/emote/living/carbon/human/unathi/can_run_emote(mob/user, status_check = TRUE, intentional = FALSE, params)
	// An exact species check excludes lizard subtypes such as ash walkers.
	var/mob/living/carbon/human/human = user
	if(!istype(human) || human.dna?.species?.type != /datum/species/lizard)
		return FALSE
	return ..()

/datum/emote/living/carbon/human/unathi/hiss
	name = "Шипеть (унати)"
	key = "hiss_u"
	key_third_person = "hisses_u"
	message = "шипит!"
	message_param = "шипит на %t!"
	message_mime = "тихо шипит!"
	audible_description = "шипение"
	sound = 'modular_bandastation/emote_panel/audio/unathi/unathihiss.ogg'

/datum/emote/living/carbon/human/unathi/roar
	name = "Рычать (унати)"
	key = "roar_u"
	key_third_person = "roars_u"
	message = "рычит!"
	message_param = "рычит на %t!"
	message_mime = "бесшумно рычит!"
	audible_description = "рычание"
	manual_specific_emote_audio_cooldown = 30 SECONDS
	sounds_by_mobtype = list(/mob/living/carbon/human = list(
		'modular_bandastation/emote_panel/audio/unathi/roar.ogg',
		'modular_bandastation/emote_panel/audio/unathi/roar2.ogg',
		'modular_bandastation/emote_panel/audio/unathi/roar3.ogg',
	))

/datum/emote/living/carbon/human/unathi/threat
	name = "Угрожать (унати)"
	key = "threat"
	key_third_person = "threatens"
	message = "угрожающе рычит!"
	message_param = "угрожающе рычит на %t!"
	message_mime = "угрожающе раскрывает пасть!"
	audible_description = "угрожающее рычание"
	sound_volume = 80
	manual_specific_emote_audio_cooldown = 16 SECONDS
	sounds_by_mobtype = list(/mob/living/carbon/human = list(
		'modular_bandastation/emote_panel/audio/unathi/threat.ogg',
		'modular_bandastation/emote_panel/audio/unathi/threat2.ogg',
	))

/datum/emote/living/carbon/human/unathi/rumble
	name = "Урчать (унати)"
	key = "rumble"
	key_third_person = "rumbles"
	message = "урчит."
	message_param = "урчит, глядя на %t."
	message_mime = "тихо урчит."
	audible_description = "урчание"
	sound_volume = 65
	manual_specific_emote_audio_cooldown = 30 SECONDS
	sounds_by_mobtype = list(/mob/living/carbon/human = list(
		'modular_bandastation/emote_panel/audio/unathi/rumble.ogg',
		'modular_bandastation/emote_panel/audio/unathi/rumble2.ogg',
	))

/datum/emote/living/carbon/human/unathi/whip
	name = "Ударить хвостом (унати)"
	key = "whip"
	key_third_person = "whips"
	message = "ударяет хвостом."
	message_param = "ударяет хвостом, грозно глядя на %t."
	message_mime = "взмахивает хвостом и бесшумно опускает его на пол."
	audible_description = "удар хвостом"
	vocal = FALSE
	sound_volume = 100
	sound = 'modular_bandastation/emote_panel/audio/unathi/whip_short.ogg'

/datum/emote/living/carbon/human/unathi/whip/can_run_emote(mob/user, status_check = TRUE, intentional = FALSE, params)
	if(!..())
		return FALSE
	var/obj/item/organ/tail/tail = user.get_organ_slot(ORGAN_SLOT_EXTERNAL_TAIL)
	var/datum/bodypart_overlay/mutant/tail/overlay = tail?.bodypart_overlay
	return overlay?.sprite_datum && overlay.sprite_datum.icon_state != SPRITE_ACCESSORY_NONE

/datum/emote/living/carbon/human/unathi/whip/long
	name = "Хлестать хвостом (унати)"
	key = "whip_l"
	key_third_person = "whips_l"
	message = "хлещет хвостом."
	message_param = "хлещет хвостом, грозно глядя на %t."
	sound = 'modular_bandastation/emote_panel/audio/unathi/whip.ogg'
