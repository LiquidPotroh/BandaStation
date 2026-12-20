# Унати

![Примеры сочетаний спрайтов в четырёх направлениях](images/unathi-preview.png)

Примеры собраны из игровых DMI. Первая строка сочетает старый вариант рогов Left Broken с капюшоном кобры и боковыми перепонками.

## Совместимость персонажей

В редакторе вид называется Unathi. В сохранениях, настройках сервера, проверках профессий и предысториях остаётся идентификатор `lizard`. Старые ключи `feature_lizard_*` сохранены. При первой загрузке старого персонажа дополнительные слои пусты, а цвета рогов, отростков и отметин берутся из цвета чешуи.

Настройка «Отростки морды» объединяет 25 вариантов и возможность убрать отростки. Выбор хранится в `feature_lizard_frills`. Для шести похожих пар сохранены названия Primera и использованы спрайты Paradise.

| Название в Primera | Спрайт Paradise |
| --- | --- |
| Simple | Long Webbed Frills |
| Short | Short Webbed Frills |
| Aquatic | Aquatic Webbed Frills |
| Big | Big Webbed Frills |
| Neck | Neck Frills |
| Neck Full | Full Neck Frills |

Если в тестовом слоте выбран только отросток морды из Paradise, он переносится вместе с цветом. Если заполнены обе старые категории, сохраняется воротник Primera. Цвет перепонок можно выбрать отдельно.

Узор морды подстраивается под круглую или острую форму. Полосы Light Tiger Body видны только на торсе. Отметины Unathi Points и Unathi Banded видны на открытых кистях и скрываются под перчатками.

В списке хвостов остались исходные варианты Primera. Тестовые варианты Unathi Smooth, Unathi Tiger и Unathi Spikes при загрузке заменяются на Smooth, Dark Tiger и Spikes соответственно.

Язык называется «Синта'унати». Сохранён выбор второго языка для персонажей с прежним значением `Draconic` или `Синтаунати`. Клавиша языка остаётся `o`.

## Отметины в игре

Кадры тестового персонажа BYOND. Сверху вниз показаны Light Tiger Body, Unathi Points, Unathi Banded и Unathi Points в экипировке инженера.

![Рисунки на теле и кистях в четырёх направлениях](images/unathi-markings.png)

## Эмоции

| Команда | Действие |
| --- | --- |
| `*hiss_u` | Шипеть |
| `*roar_u` | Рычать |
| `*threat` | Угрожающе рычать |
| `*rumble` | Урчать |
| `*whip` | Ударить хвостом |
| `*whip_l` | Хлестать хвостом |

Общие команды `*hiss`, `*roar` и `*wag` сохранены. Два удара хвостом требуют видимого варианта хвоста и не наносят урона. Виляние существующих органических хвостов и шипов замедлено до задержек кадров [Paradise SS220](https://github.com/ss220-space/Paradise/blob/b3b59ff2f7de355abdb6caf87af94462e21490bb/icons/mob/clothing/body_accessory.dmi): 0,8 секунды на крайних кадрах, 0,5 на остальных. У механического хвоста унати восемь кадров с задержкой по 1,075 секунды для сопоставимого полного цикла. Спрайты и имена состояний не изменены.

Команда `*laugh` использует два новых расовых звука (по одному для мужского и женского телосложения). Для `*laughevil` случайно выбирается один из двух звуков соответствующего пола. `*giggle` по-прежнему использует общие человеческие звуки.

## Источники

Материалы [Paradise SS220, b3b59ff2](https://github.com/ss220-space/Paradise/tree/b3b59ff2f7de355abdb6caf87af94462e21490bb) использованы по [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). Маски адаптированы к умножению цветов, частям тела и слоям Primera. Звуковые файлы перенесены без перекодирования.

- Рога, отростки, отметины и расовые звуки от captainnelly — [#2679](https://github.com/ss220-space/Paradise/pull/2679), [#2697](https://github.com/ss220-space/Paradise/pull/2697), [#2973](https://github.com/ss220-space/Paradise/pull/2973).
- [Маски морды](https://github.com/ss220-space/Paradise/commit/29399a31) от KasparoVy. [Шипение](https://github.com/ss220-space/Paradise/commit/6572a5f5) от Jamius (Freesound), добавлено KasparoVy.
- Основа тела и стандартные аксессуары — tgstation, BandaStation и Primera. Значок языка уже присутствует в `icons/ui/chat/language.dmi` в состоянии `lizard`.

- Обычный мужской смех — [Monkestation, lizard_laugh.ogg](https://github.com/Monkestation/Monkestation2.0/blob/554f9c480fc7111c0f0f3ec8dc3df9ec9b756f4b/sound/mobs/humanoids/lizard/lizard_laugh.ogg), перенесён без изменений. Женский смех и четыре варианта зловещего смеха — обработка этого звука и человеческих звуков Primera. Точные исходники указаны в [credit.txt](../emote_panel/audio/unathi/credit.txt) и метаданных производных OGG. Лицензия — CC BY-SA 3.0.
