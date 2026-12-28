import 'package:flutter/material.dart';

import '../models/food_habit.dart';

const List<FoodHabit> kFoodHabits = <FoodHabit>[
  FoodHabit(
    id: 'coarse-grains',
    title: 'Coarse grains as daily staples',
    root: 'Pre-rice-and-wheat grain cultures',
    practice:
        'Before polished rice and wheat dominated, toughened millets such as ragi, bajra, jowar and kodo were the everyday calories of villages across the Deccan, Thar and hills.',
    whyItEndured:
        'They need little rain, store well and keep families fed through dry seasons — which is why ragi mudde and bajra roti remain daily foods rather than relics.',
    exampleDishIds: <String>[
      'ragi-mudde',
      'bajra-roti',
      'jowar-bhakri',
      'kodo-millet-khichdi',
    ],
    icon: Icons.grain_outlined,
  ),
  FoodHabit(
    id: 'fermentation',
    title: 'Overnight fermentation',
    root: 'Ancient batter and curd traditions',
    practice:
        'Rice-and-lentil batters were left to ferment overnight in warm kitchens before being steamed or griddled into idli, dosa, appam and dhokla.',
    whyItEndured:
        'Natural leavening makes the batter rise, deepens flavour and makes the grains easier to digest, while cooked tiffins keep for the next morning.',
    exampleDishIds: <String>[
      'idli-sambar',
      'masala-dosa',
      'appam-stew',
      'dhokla',
    ],
    icon: Icons.air_outlined,
  ),
  FoodHabit(
    id: 'drying-storage',
    title: 'Sun-drying & lean-season storage',
    root: 'Pre-refrigeration preservation',
    practice:
        'Surplus harvests were dried, pickled or shaped into shelf-stable pieces: sun-dried rice-lentil dumplings, horse gram, papad, vadi, dried chillies and mango pickles.',
    whyItEndured:
        'A dry pantry carried households through monsoons and lean months; dried pulses and dumplings cook into hearty meals in minutes with ghee or mustard oil.',
    exampleDishIds: <String>['chhattisgarhi-bari', 'sundal'],
    icon: Icons.wb_sunny_outlined,
  ),
  FoodHabit(
    id: 'seasonal-local',
    title: 'Eating strictly in season',
    root: 'Regional harvest calendars',
    practice:
        'Winter meant mustard greens and red carrots in the north; monsoon brought fresh corn and drumsticks in the west; coastal kitchens cooked what the tide delivered.',
    whyItEndured:
        'Cooking the local harvest needs little more than a simple tempering, giving dishes like Sarson ka Saag, Undhiyu and Bhutte ka Kees their distinct seasonal character.',
    exampleDishIds: <String>[
      'sarson-ka-saag',
      'gajar-ka-halwa',
      'undhiyu',
      'bhutte-ka-kees',
    ],
    icon: Icons.calendar_month_outlined,
  ),
  FoodHabit(
    id: 'fasting-offerings',
    title: 'Fasting & temple offerings',
    root: 'Vrata and festival foodways',
    practice:
        'On fasting and temple days, kitchens turned to grain-free or mild foods: foxtail millet pongal, temple sundal, steamed modak and ghee-scented palkova.',
    whyItEndured:
        'Simple, sattvic preparations made with milk, jaggery, coconut and millet became a shared language of devotion across castes and regions.',
    exampleDishIds: <String>[
      'foxtail-millet-pongal',
      'sundal',
      'modak',
      'kanchipuram-idli',
    ],
    icon: Icons.self_improvement_outlined,
  ),
  FoodHabit(
    id: 'cultured-dairy',
    title: 'Curd, buttermilk & cultured dairy',
    root: 'Household dairy preservation',
    practice:
        'Milk left to set into curd, then churned into buttermilk or hung in cloth for shrikhand, was a way to keep milk usable without refrigeration.',
    whyItEndured:
        'Cultured dairy cools the palate beside fiery spices, tenderises slow-cooked gravies like Kashmiri Yakhni and turns into a cooling summer sweet.',
    exampleDishIds: <String>['shrikhand', 'kashmiri-yakhni', 'appam-stew'],
    icon: Icons.water_drop_outlined,
  ),
];
