import 'package:flutter/material.dart';

import '../models/preservation_method.dart';

const List<PreservationMethod> kPreservationMethods = <PreservationMethod>[
  PreservationMethod(
    id: 'sun-drying',
    name: 'Sun-drying & dehydration',
    principle: 'Removes water so mould and bacteria cannot grow',
    keepsFor: 'Dry, airtight jars for months',
    story:
        'Before refrigeration, the sun was the pantry. Rolled lentil papad, sun-dried Chhattisgarhi bari and dried horse gram were spread on mats through the dry season, then roasted or soaked back into a meal whenever needed.',
    exampleDishIds: <String>['papad', 'chhattisgarhi-bari', 'sundal'],
    icon: Icons.wb_sunny_outlined,
  ),
  PreservationMethod(
    id: 'pickling',
    name: 'Salt, chilli & oil pickling',
    principle: 'Salt draws out moisture, acid and spices inhibit spoilage, oil seals out air',
    keepsFor: 'Six months to a year in a sealed jar',
    story:
        'Andhra avakaya and gongura pickle show how salt, chilli, garlic and raw mustard oil turn a short seasonal harvest into a year-round accompaniment — the flavour deepens as the months pass.',
    exampleDishIds: <String>['avakaya', 'gongura-pickle'],
    icon: Icons.local_fire_department_outlined,
  ),
  PreservationMethod(
    id: 'fermentation',
    name: 'Fermentation & lactic acidity',
    principle: 'Friendly bacteria produce acid that protects the food and improves digestibility',
    keepsFor: 'Batter kept cool for a day or two; cultured curd for several days',
    story:
        'Overnight idli and dhokla batters, appam toddy batter and hung curd for shrikhand all rely on natural fermentation, turning perishable grains and milk into tangy, longer-keeping foods.',
    exampleDishIds: <String>[
      'idli-sambar',
      'dhokla',
      'appam-stew',
      'shrikhand',
    ],
    icon: Icons.air_outlined,
  ),
  PreservationMethod(
    id: 'smoking',
    name: 'Smoking & fire-drying',
    principle: 'Dry heat and wood smoke dry the surface and deposit preservative compounds',
    keepsFor: 'Weeks in a cool, dry place or longer when cured',
    story:
        'In the Naga hills and coastal fishing villages, meat and fish are hung above the hearth or smoked over bamboo and hardwood, giving bamboo-shoot pork its unmistakable depth and keeping it through lean days.',
    exampleDishIds: <String>['naga-bamboo-pork'],
    icon: Icons.outdoor_grill_outlined,
  ),
  PreservationMethod(
    id: 'reduction',
    name: 'Slow reduction & concentration',
    principle: 'Long gentle cooking evaporates water and binds what remains',
    keepsFor: 'Several days to weeks when cooled and sealed',
    story:
        'Milk simmered down until it turns grainy becomes Dharapuram Palkova, and winter carrots cooked patiently with milk and ghee become Gajar ka Halwa — both concentrated enough to keep far longer than fresh milk.',
    exampleDishIds: <String>['palkova', 'gajar-ka-halwa'],
    icon: Icons.local_dining_outlined,
  ),
  PreservationMethod(
    id: 'sugar-syrup',
    name: 'Jaggery, sugar & syrup',
    principle: 'High sugar concentration binds available water and protects the sweet',
    keepsFor: 'Weeks in a cool, dry sweet box',
    story:
        'Mithai makers rely on precisely cooked sugar and jaggery syrups: Gulab Jamun rests in rose syrup, Shondesh sets as reduced milk solids, and coconut-jaggery fillings keep inside Modak and Assamese Pitha.',
    exampleDishIds: <String>['gulab-jamun', 'shondesh', 'modak', 'pitha'],
    icon: Icons.cake_outlined,
  ),
];
