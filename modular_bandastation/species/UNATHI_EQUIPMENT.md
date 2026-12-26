# Экипировка унати

Для унатхов используются надетые спрайты. Иконки предметов на полу, в руке и в инвентаре не меняются. Выбор зависит от исходного DMI и состояния в конкретном слоте. Расовые листы самого предмета, в том числе у экспедиционных МОДов, имеют приоритет.

## Как выбирается спрайт

- Для масок учитывается форма морды на текущей голове. Если отдельного острого варианта нет, используется общий. Смещение морды применяется только к стандартной маске.
- Визор МОДа берётся из того же листа, что и шлем. У отдельных расцветок собственные исходные файлы. Поднятые забрала и раскрытые части сохраняют свои состояния.
- Покрой униформы зависит от формы ног. У пальцеходящих вариантов сохраняются детали штанин. В отсутствие отдельного состояния остаётся штатная подгонка. У закрытых МОДов нижняя часть нагрудника подогнана до верхнего края ботинок своей расцветки. У делового костюма `psuit` пиджак оставляет видимыми брюки униформы. Два листа ботинок взяты из [ветки обуви](https://github.com/LiquidPotroh/BandaStation/commit/2c5322c7421c4679e503e4e336e52a449efe65c1) без изменений.
- Перекрашиваемые вещи используют исходные рецепты GAGS с подогнанными слоями. Хамелеон использует текущую маскировку.
- Если геометрия подходит без изменений или состояние отсутствует, остаётся стандартное отображение. Вспомогательные слои для перекраски могут повторять человеческие. Нестандартные размеры кадра и порядок направлений сохраняются.

Привязки DMI и конфигураций перекраски находятся в [unathi_clothing.dm](code/clothing/unathi_clothing.dm). Выбор между вариантами выполняется в [items.dm](code/clothing/items.dm). Для нового предмета сначала проверьте его фактический файл при ношении и состояние после смены режима. Сверяйте оба профиля, вид спереди и со спины.

## Источники графики

Для переноса из Paradise SS220 сравниваются человеческие варианты обеих сборок по RGBA на объединении видимых пикселей всех направлений и кадров. Допускается различие менее 5% при совместимой анимации. Совпадение имени само по себе не считается совпадением спрайтов. В остальных случаях основой служит человеческий спрайт Primera. Маски и шлемы подогнаны по профилю морды, одежда по плечам, бокам и основанию хвоста. У костюмов с нарисованными ногами или хвостом Paradise низ адаптирован к отдельным конечностям Primera.

### Дополнительные совпадения

Источник — [Paradise SS220, e74986c3](https://github.com/ss220-space/Paradise/tree/e74986c3adf76b8458a7bf08f3168c5edfb19f30/icons/mob/clothing/species/unathi), CC BY-SA 3.0. Авторство указано в истории исходных [шлемов](https://github.com/ss220-space/Paradise/commits/e74986c3adf76b8458a7bf08f3168c5edfb19f30/icons/mob/clothing/species/unathi/helmet.dmi), [масок](https://github.com/ss220-space/Paradise/commits/e74986c3adf76b8458a7bf08f3168c5edfb19f30/icons/mob/clothing/species/unathi/mask.dmi) и [костюмов](https://github.com/ss220-space/Paradise/commits/e74986c3adf76b8458a7bf08f3168c5edfb19f30/icons/mob/clothing/species/unathi/suit.dmi).

| Лист унати в Primera | Состояние | Лист Paradise | Состояние Paradise | Различие базы |
| --- | --- | --- | --- | --- |
| objects_head_helmet.dmi | hardsuit0-sec | helmet.dmi | hardsuit0-sec | 0% |
| objects_head_helmet.dmi | hardsuit1-sec | helmet.dmi | hardsuit1-sec | 0% |
| mask.dmi | syndicate | mask.dmi | swat | 1,84% |
| mask_sharp.dmi | syndicate | mask.dmi | swat_sharp | 1,84% |
| suits_spacesuit.dmi | space | suit.dmi | spacenew | 1,78% |
| suits_spacesuit.dmi | void | suit.dmi | void_red | 0,74% |
| suits_armor.dmi | cultrobes_t | suit.dmi | cultrobes | 0% |
| suits_armor.dmi | cultrobesalt_t | suit.dmi | cultrobesalt | 0% |
| suits_costume.dmi | carp_casual_t | suit.dmi | carp_casual | 2,90% |
| suits_costume.dmi | lingspacesuit_t | suit.dmi | lingspacesuit | 0% |

### Исходный перенос

Источник — [Paradise SS220, b3b59ff2](https://github.com/ss220-space/Paradise/tree/b3b59ff2f7de355abdb6caf87af94462e21490bb/icons/mob/clothing), CC BY-SA 3.0. Авторство и история оригиналов в исходных DMI. Перечислены исходные пары до подгонки к анатомии Primera.

| Лист Primera | Состояние | Исходный расовый лист Paradise | Состояние Paradise | Различие базы |
| --- | --- | --- | --- | --- |
| mask.dmi → mask.dmi | balaclava | species/unathi/mask.dmi | balaclava | 1.15% |
| mask.dmi → mask_sharp.dmi | balaclava | species/unathi/mask.dmi | balaclava_sharp | 1.15% |
| mask.dmi → mask.dmi | breath | species/unathi/mask.dmi | breath | 2.56% |
| mask.dmi → mask_sharp.dmi | breath | species/unathi/mask.dmi | breath_sharp | 2.56% |
| mask.dmi → mask.dmi | breath_up | species/unathi/mask.dmi | breath_up | 0.00% |
| mask.dmi → mask_sharp.dmi | breath_up | species/unathi/mask.dmi | breath_up_sharp | 0.00% |
| mask.dmi → mask.dmi | death | species/unathi/mask.dmi | death | 0.00% |
| mask.dmi → mask_sharp.dmi | death | species/unathi/mask.dmi | death_sharp | 0.00% |
| mask.dmi → mask.dmi | fake-moustache | species/unathi/mask.dmi | fake-moustache | 0.00% |
| mask.dmi → mask.dmi | gas_alt | species/unathi/mask.dmi | gas_alt | 0.00% |
| mask.dmi → mask_sharp.dmi | gas_alt | species/unathi/mask.dmi | gas_alt_sharp | 0.00% |
| mask.dmi → mask.dmi | luchador | species/unathi/mask.dmi | luchador | 0.00% |
| mask.dmi → mask.dmi | luchag | species/unathi/mask.dmi | luchag | 0.00% |
| mask.dmi → mask.dmi | medical | species/unathi/mask.dmi | medical | 0.00% |
| mask.dmi → mask_sharp.dmi | medical | species/unathi/mask.dmi | medical_sharp | 0.00% |
| mask.dmi → mask.dmi | medical_up | species/unathi/mask.dmi | medical_up | 0.00% |
| mask.dmi → mask_sharp.dmi | medical_up | species/unathi/mask.dmi | medical_up_sharp | 0.00% |
| mask.dmi → mask.dmi | owl | species/unathi/mask.dmi | owl | 0.00% |
| mask.dmi → mask_sharp.dmi | owl | species/unathi/mask.dmi | owl_sharp | 0.00% |
| mask.dmi → mask.dmi | sechailer | species/unathi/mask.dmi | sechailer | 0.00% |
| mask.dmi → mask_sharp.dmi | sechailer | species/unathi/mask.dmi | sechailer_sharp | 0.00% |
| mask.dmi → mask.dmi | sechailer_up | species/unathi/mask.dmi | sechailer_up | 0.00% |
| mask.dmi → mask_sharp.dmi | sechailer_up | species/unathi/mask.dmi | sechailer_up_sharp | 0.00% |
| mask.dmi → mask.dmi | sexymime | species/unathi/mask.dmi | sexymime | 0.00% |
| mask.dmi → mask_sharp.dmi | sexymime | species/unathi/mask.dmi | sexymime_sharp | 0.00% |
| mask.dmi → mask.dmi | sterile | species/unathi/mask.dmi | sterile | 0.00% |
| mask.dmi → mask_sharp.dmi | sterile | species/unathi/mask.dmi | sterile_sharp | 0.00% |
| mask.dmi → mask.dmi | sterile_up | species/unathi/mask.dmi | sterile_up | 0.00% |
| mask.dmi → mask_sharp.dmi | sterile_up | species/unathi/mask.dmi | sterile_up_sharp | 0.00% |
| mask.dmi → mask.dmi | weldingmask | species/unathi/mask.dmi | weldingmask | 0.00% |
| mask.dmi → mask_sharp.dmi | weldingmask | species/unathi/mask.dmi | weldingmask_sharp | 0.00% |
| mask.dmi → mask.dmi | weldingmaskup | species/unathi/mask.dmi | weldingmask_up | 0.00% |
| mask.dmi → mask_sharp.dmi | weldingmaskup | species/unathi/mask.dmi | weldingmaskup_sharp | 0.00% |
| mask.dmi → mask.dmi | cigaroff | species/unathi/mask.dmi | cigaroff | 0.00% |
| mask.dmi → mask.dmi | cigoff | species/unathi/mask.dmi | cigoff | 0.00% |
| mask.dmi → mask.dmi | cobpipeoff | species/unathi/mask.dmi | cobpipeoff | 0.00% |
| mask.dmi → mask.dmi | spliffoff | species/unathi/mask.dmi | spliffoff | 0.00% |
| head/utility.dmi → head_utility.dmi | welding | species/unathi/helmet.dmi | welding | 0.00% |
| head/costume.dmi → head_costume.dmi | lingspacehelmet | species/unathi/helmet.dmi | lingspacehelmet | 0.00% |
| head/utility.dmi → head_utility.dmi | weldingup | species/unathi/helmet.dmi | welding_up | 0.00% |
| head/helmet.dmi → head_helmet.dmi | hostile_env_glass | species/unathi/helmet.dmi | hostile_env_glass | 0.00% |
| suits/armor.dmi → suits_armor.dmi | knight_yellow | species/unathi/suit.dmi | knight_yellow | 0.00% |
| suits/armor.dmi → suits_armor.dmi | knight_green | species/unathi/suit.dmi | knight_green | 0.00% |
| suits/armor.dmi → suits_armor.dmi | knight_red | species/unathi/suit.dmi | knight_red | 0.00% |
| suits/armor.dmi → suits_armor.dmi | knight_blue | species/unathi/suit.dmi | knight_blue | 0.00% |
| suits/armor.dmi → suits_armor.dmi | lingarmor | species/unathi/suit.dmi | lingarmor | 0.00% |
| suits/chaplain.dmi → suits_chaplain.dmi | clockwork_cuirass | species/unathi/suit.dmi | clockwork_cuirass | 0.00% |
| suits/jacket.dmi → suits_jacket.dmi | straight_jacket | species/unathi/suit.dmi | straight_jacket | 0.00% |
| suits/utility.dmi → suits_utility.dmi | apron | species/unathi/suit.dmi | apron | 0.00% |
| suits/costume.dmi → suits_costume.dmi | chickensuit | species/unathi/suit.dmi | chickensuit | 0.00% |
| suits/wizard.dmi → suits_wizard.dmi | magusred | species/unathi/suit.dmi | magusred | 0.00% |
| suits/wizard.dmi → suits_wizard.dmi | magusblue | species/unathi/suit.dmi | magusblue | 0.00% |
| suits/costume.dmi → suits_costume.dmi | carp_casual | species/unathi/suit.dmi | carp_casual | 0.00% |
| suits/costume.dmi → suits_costume.dmi | lingspacesuit | species/unathi/suit.dmi | lingspacesuit | 0.00% |
| feet.dmi → feet.dmi | clown | species/unathi/shoes.dmi | clown | 0.00% |
| feet.dmi → feet.dmi | ducky_shoes | species/unathi/shoes.dmi | ducky | 0.00% |
| feet.dmi → feet.dmi | griffinboots | species/unathi/shoes.dmi | griffinboots | 1.22% |
| feet.dmi → feet.dmi | roman | species/unathi/shoes.dmi | roman | 0.00% |
| feet.dmi → feet.dmi | tourist | species/unathi/shoes.dmi | tourist | 0.00% |
| feet.dmi → feet.dmi | wizard | species/unathi/shoes.dmi | wizard | 0.00% |
| feet.dmi → feet.dmi | ysing | species/unathi/shoes.dmi | ysing | 0.00% |
| feet.dmi → feet.dmi | winterboots | species/unathi/shoes.dmi | winterboots | 0.00% |
| feet.dmi → feet.dmi | explorer | species/unathi/shoes.dmi | explorer | 0.00% |
| feet.dmi → feet.dmi | cowboy_brown | species/unathi/shoes.dmi | cowboy_brown | 0.00% |
| feet.dmi → feet.dmi | cowboy_black | species/unathi/shoes.dmi | cowboy_black | 0.00% |
| feet.dmi → feet.dmi | cowboy_white | species/unathi/shoes.dmi | cowboy_white | 0.00% |
| feet.dmi → feet.dmi | cowboy_fancy | species/unathi/shoes.dmi | cowboy_fancy | 0.00% |
| feet.dmi → feet.dmi | clockwork_treads | species/unathi/shoes.dmi | clockwork_treads | 0.00% |
| under/misc.dmi → under_misc.dmi | durathread | species/unathi/uniform.dmi | durathread_s | 4.21% |
| under/shorts_pants_shirts.dmi → under_shorts_pants_shirts.dmi | camopants | species/unathi/uniform.dmi | camopants_s | 4.62% |
| under/misc.dmi → under_misc.dmi | blue_pyjamas | species/unathi/uniform.dmi | blue_pyjamas_s | 3.93% |
| under/misc.dmi → under_misc.dmi | red_pyjamas | species/unathi/uniform.dmi | red_pyjamas_s | 3.93% |
| under/misc.dmi → under_misc.dmi | assistant_formal | species/unathi/uniform.dmi | assistant_formal_s | 4.52% |
| under/costume.dmi → under_costume.dmi | kilt | species/unathi/uniform.dmi | kilt_s | 3.70% |
| under/misc.dmi → under_misc.dmi | overalls | species/unathi/uniform.dmi | overalls_s | 3.82% |
| under/security.dmi → under_security.dmi | detective_skirt | species/unathi/uniform.dmi | detective_skirt_s | 4.06% |
| underwear.dmi → underwear.dmi | male_midway | species/unathi/underwear.dmi | uw_male_midway_s | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | standard-helmet-visor | modsuit/species/unathi/mod_clothing.dmi | standard-helmet-visor | 4.62% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | mining-boots-sealed | modsuit/species/unathi/mod_clothing.dmi | mining-boots-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | mining-boots | modsuit/species/unathi/mod_clothing.dmi | mining-boots | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | asteroid-boots-sealed | modsuit/species/unathi/mod_clothing.dmi | asteroid-boots-sealed | 4.20% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | asteroid-boots | modsuit/species/unathi/mod_clothing.dmi | asteroid-boots | 4.20% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | corpsman-chestplate | modsuit/species/unathi/mod_clothing.dmi | corpsman-chestplate | 1.11% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | research-gauntlets-sealed | modsuit/species/unathi/mod_clothing.dmi | research-gauntlets-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | research-boots-sealed | modsuit/species/unathi/mod_clothing.dmi | research-boots-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | research-boots | modsuit/species/unathi/mod_clothing.dmi | research-boots | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | magnate-boots-sealed | modsuit/species/unathi/mod_clothing.dmi | magnate-boots-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | magnate-boots | modsuit/species/unathi/mod_clothing.dmi | magnate-boots | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | cosmohonk-helmet-sealed | modsuit/species/unathi/mod_clothing.dmi | cosmohonk-helmet-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | cosmohonk-chestplate-sealed | modsuit/species/unathi/mod_clothing.dmi | cosmohonk-chestplate-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | cosmohonk-chestplate | modsuit/species/unathi/mod_clothing.dmi | cosmohonk-chestplate | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | cosmohonk-boots-sealed | modsuit/species/unathi/mod_clothing.dmi | cosmohonk-boots-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | cosmohonk-boots | modsuit/species/unathi/mod_clothing.dmi | cosmohonk-boots | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | honkerative-helmet | modsuit/species/unathi/mod_clothing.dmi | honkerative-helmet | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | honkerative-chestplate-sealed | modsuit/species/unathi/mod_clothing.dmi | honkerative-chestplate-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | honkerative-chestplate | modsuit/species/unathi/mod_clothing.dmi | honkerative-chestplate | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | honkerative-boots-sealed | modsuit/species/unathi/mod_clothing.dmi | honkerative-boots-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | honkerative-boots | modsuit/species/unathi/mod_clothing.dmi | honkerative-boots | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | prototype-helmet-sealed | modsuit/species/unathi/mod_clothing.dmi | prototype-helmet-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | prototype-helmet | modsuit/species/unathi/mod_clothing.dmi | prototype-helmet | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | prototype-chestplate-sealed | modsuit/species/unathi/mod_clothing.dmi | prototype-chestplate-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | prototype-chestplate | modsuit/species/unathi/mod_clothing.dmi | prototype-chestplate | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | prototype-boots-sealed | modsuit/species/unathi/mod_clothing.dmi | prototype-boots-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | prototype-boots | modsuit/species/unathi/mod_clothing.dmi | prototype-boots | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | debug-helmet-sealed | modsuit/species/unathi/mod_clothing.dmi | debug-helmet-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | debug-helmet | modsuit/species/unathi/mod_clothing.dmi | debug-helmet | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | debug-chestplate-sealed | modsuit/species/unathi/mod_clothing.dmi | debug-chestplate-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | debug-chestplate | modsuit/species/unathi/mod_clothing.dmi | debug-chestplate | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | debug-boots-sealed | modsuit/species/unathi/mod_clothing.dmi | debug-boots-sealed | 0.00% |
| modsuit/mod_clothing.dmi → modsuit_mod_clothing.dmi | debug-boots | modsuit/species/unathi/mod_clothing.dmi | debug-boots | 0.00% |
| modsuit/mod_modules.dmi → modsuit_mod_modules.dmi | module_insignia-inquisitory | modsuit/species/unathi/mod_modules.dmi | module_insignia-inquisitory | 0.00% |
