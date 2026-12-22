// MARK: Shoes //

// MARK: Misc shoes
/obj/item/clothing/shoes/footwraps
	name = "cloth footwraps"
	desc = "Длинные полосы ткани обвивают ступни и щиколотки, оставляя пальцы свободными."
	icon = 'modular_bandastation/objects/icons/obj/clothing/footwraps.dmi'
	icon_state = "footwraps"
	inhand_icon_state = "footwraps"
	greyscale_config = /datum/greyscale_config/footwraps
	greyscale_config_worn = /datum/greyscale_config/footwraps/worn
	greyscale_config_inhand_left = /datum/greyscale_config/footwraps/inhand_left
	greyscale_config_inhand_right = /datum/greyscale_config/footwraps/inhand_right
	greyscale_colors = "#D5C5AB"
	flags_1 = IS_PLAYER_COLORABLE_1 | NO_NEW_GAGS_PREVIEW_1
	fastening_type = SHOES_STRAPS
	resistance_flags = FLAMMABLE

/obj/item/clothing/shoes/footwraps/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/gags_recolorable)

/datum/greyscale_config/footwraps
	name = "Cloth footwraps"
	icon_file = 'modular_bandastation/objects/icons/obj/clothing/footwraps.dmi'
	json_config = 'code/datums/greyscale/json_configs/bandastation/footwraps.json'

/datum/greyscale_config/footwraps/worn
	name = "Cloth footwraps (Worn)"
	icon_file = 'modular_bandastation/objects/icons/mob/clothing/footwraps.dmi'

/datum/greyscale_config/footwraps/inhand_left
	name = "Cloth footwraps (Left hand)"
	icon_file = 'modular_bandastation/objects/icons/mob/inhands/footwraps_left.dmi'

/datum/greyscale_config/footwraps/inhand_right
	name = "Cloth footwraps (Right hand)"
	icon_file = 'modular_bandastation/objects/icons/mob/inhands/footwraps_right.dmi'

/obj/item/clothing/shoes/shark
	name = "shark shoes"
	desc = "Эти тапочки сделаны из акульей кожи, или нет?"
	icon = 'modular_bandastation/objects/icons/obj/clothing/shoes.dmi'
	worn_icon = 'modular_bandastation/objects/icons/mob/clothing/shoes.dmi'
	icon_state = "shark"
	lefthand_file = 'modular_bandastation/objects/icons/mob/inhands/clothing_left_hand.dmi'
	righthand_file = 'modular_bandastation/objects/icons/mob/inhands/clothing_right_hand.dmi'

/obj/item/clothing/shoes/shark/light
	name = "light shark shoes"
	icon_state = "shark_light"

// MARK: CentCom
/obj/item/clothing/shoes/laceup/centcom
	name = "fleet officer's laceup shoes"
	desc = "Деловые флотские вездеходы из натуральной кожи. Пик моды."
	clothing_traits = list(TRAIT_NO_SLIP_ALL)

/obj/item/clothing/shoes/jackboots/centcom
	name = "fleet officer's jackboots"
	desc = "Стандартный вариант тактической обуви, выпускаемой Нанотрейзен."
	clothing_traits = list(TRAIT_NO_SLIP_ALL)

// MARK: Etamin ind.
/obj/item/clothing/shoes/etamin_shoes
	name = "Gold On Black shoes"
	desc = "Черный ботинки в классическом стиле с легким золотым напылением от корпорации Etamin Industries."
	icon = 'modular_bandastation/objects/icons/obj/clothing/shoes.dmi'
	worn_icon = 'modular_bandastation/objects/icons/mob/clothing/shoes.dmi'
	icon_state = "ei_shoes"
