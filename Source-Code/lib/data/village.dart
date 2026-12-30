import 'package:flutter/material.dart';

import '../models/village_tradition.dart';

const List<VillageTradition> kVillageTraditions = <VillageTradition>[
  VillageTradition(
    id: 'chulha',
    title: 'The chulha and woodsmoke',
    summary: 'A mud-and-brick hearth burning twigs, crop residue or dried dung cakes.',
    details:
        'Every village kitchen centres on a low earthen chulha. Cooking over an open flame gives flatbreads their blistered spots and lends curries, roasted chillies and smoked meats a subtle smoky aroma that a gas burner cannot reproduce.',
    exampleDishIds: <String>[
      'litti-chokha',
      'naga-bamboo-pork',
      'aloo-ke-gutke',
    ],
    icon: Icons.local_fire_department_outlined,
  ),
  VillageTradition(
    id: 'earth-heat',
    title: 'Clay pots, ash and pit heat',
    summary: 'Slow cooking in earthenware, buried pits or mounds of hot ash.',
    details:
        'Where fuel is scarce, heat is conserved rather than burnt. Clay matlus are buried under embers for winter vegetables, baati bake in ash, and dough is wrapped in leaves and roasted directly on the hearth.',
    exampleDishIds: <String>['undhiyu', 'litti-chokha', 'siddu', 'dal-baati-churma'],
    icon: Icons.terrain_outlined,
  ),
  VillageTradition(
    id: 'forage',
    title: 'Fields, forests and kitchen gardens',
    summary: 'Seasonal greens, bamboo shoots, tubers, wild mustard and millets.',
    details:
        'Village cooking follows what the land gives that week: mustard and bathua greens in winter, tender bamboo shoots after the rains, yams, colocasia and forest chillies. Nothing is wasted, and every ingredient has a short, local journey.',
    exampleDishIds: <String>[
      'chhattisgarhi-bari',
      'assamese-khar',
      'naga-bamboo-pork',
      'sarson-ka-saag',
    ],
    icon: Icons.eco_outlined,
  ),
  VillageTradition(
    id: 'preserve',
    title: 'Sun-drying and storing for lean seasons',
    summary: 'Pickles, papads, sattu, dried chillies and sun-dried lentils.',
    details:
        'Harvest surpluses are dried, roasted and sealed in earthen jars so the kitchen stays fed through monsoons and lean months. Roasted gram flour becomes sattu, chillies are sun-cured, and pulses are sprouted or dried for quick meals.',
    exampleDishIds: <String>[
      'litti-chokha',
      'sundal',
      'dal-baati-churma',
    ],
    icon: Icons.wb_sunny_outlined,
  ),
  VillageTradition(
    id: 'grain-pulse',
    title: 'Everyday grain, pulse and buttermilk meals',
    summary: 'Millets, coarse rotis, a pot of dal and whatever greens are at hand.',
    details:
        'The daily village meal is modest and balanced: a thick roti or bowl of rice, a simmering pot of lentils, a spiced vegetable cooked in mustard oil, and buttermilk or curd to finish. Spices are used sparingly and often grown nearby.',
    exampleDishIds: <String>[
      'dalma',
      'aloo-ke-gutke',
      'sarson-ka-saag',
      'chhattisgarhi-bari',
    ],
    icon: Icons.soup_kitchen_outlined,
  ),
  VillageTradition(
    id: 'community',
    title: 'Cooking together for festivals and weddings',
    summary: 'Communal pots, shared labour and food made for the whole hamlet.',
    details:
        'Village feasts are collective work: neighbours grind spices, roll rotis and tend huge handis over wood fires. Dishes like dal-baati-churma, dalma and undhiyu scale from a family pot to a whole village celebration.',
    exampleDishIds: <String>[
      'dal-baati-churma',
      'dalma',
      'undhiyu',
      'litti-chokha',
    ],
    icon: Icons.groups_outlined,
  ),
];
