import 'package:flutter/material.dart';

import '../models/healthy_group.dart';

const List<HealthyGroup> kHealthyGroups = <HealthyGroup>[
  HealthyGroup(
    id: 'fermented',
    title: 'Fermented & steamed',
    summary: 'Batter leavened overnight and cooked with little or no oil.',
    why:
        'Fermentation makes rice-and-lentil batters lighter to digest, while steaming avoids the heavy oil of frying. Idli, appam and dhokla are everyday examples eaten across South and West India.',
    exampleDishIds: <String>[
      'idli-sambar',
      'dhokla',
      'appam-stew',
      'kanchipuram-idli',
      'kuzhi-paniyaram',
      'masala-dosa',
    ],
    icon: Icons.air_outlined,
  ),
  HealthyGroup(
    id: 'pulses',
    title: 'Lentils, pulses & sattu',
    summary: 'Plant protein and fibre from dals, chickpeas and roasted gram flour.',
    why:
        'A pot of dal or a bowl of sundal supplies steady energy and satiety with modest fat. Litti stuffed with sattu and Chhattisgarhi rice-lentil dumplings are filling village staples.',
    exampleDishIds: <String>[
      'dalma',
      'litti-chokha',
      'sundal',
      'chhattisgarhi-bari',
      'adai',
    ],
    icon: Icons.grain_outlined,
  ),
  HealthyGroup(
    id: 'greens',
    title: 'Leafy greens & seasonal vegetables',
    summary: 'Mustard greens, drumsticks, corn, beans and winter roots.',
    why:
        'Regional cooking turns whatever is in season into a fibre-rich side or main, usually with mustard oil, ginger and a simple tempering rather than rich gravies.',
    exampleDishIds: <String>[
      'sarson-ka-saag',
      'undhiyu',
      'avial',
      'aloo-ke-gutke',
      'bhutte-ka-kees',
    ],
    icon: Icons.eco_outlined,
  ),
  HealthyGroup(
    id: 'lean-protein',
    title: 'River fish & spiced lean meats',
    summary: 'Light curries, fresh spices and modest portions of protein.',
    why:
        'Bengali machher jhol is deliberately thin and vegetable-forward, Goan fish curry uses coconut and kokum rather than cream, and Chettinad chicken relies on roasted spices instead of heavy sauces.',
    exampleDishIds: <String>[
      'machher-jhol',
      'goan-fish-curry',
      'chettinad-chicken',
      'kashmiri-yakhni',
    ],
    icon: Icons.set_meal_outlined,
  ),
  HealthyGroup(
    id: 'yoghurt',
    title: 'Curd, yoghurt & gentle gravies',
    summary: 'Cultured dairy and mild, aromatic spice blends.',
    why:
        'Yoghurt-based dishes such as Kashmiri Yakhni and fermented appam batters bring a cooling, tangy balance, while alkaline Assamese khar uses very little oil.',
    exampleDishIds: <String>[
      'kashmiri-yakhni',
      'appam-stew',
      'assamese-khar',
      'ven-pongal',
    ],
    icon: Icons.water_drop_outlined,
  ),
  HealthyGroup(
    id: 'everyday',
    title: 'Light everyday meals',
    summary: 'Quick grain-and-vegetable dishes that are warming, not heavy.',
    why:
        'Flattened rice (poha), grated corn bhutte ka Kees, dalma and spiced potatoes make nourishing daily meals from humble local ingredients with minimal frying.',
    exampleDishIds: <String>[
      'indori-poha',
      'bhutte-ka-kees',
      'dalma',
      'aloo-ke-gutke',
      'sundal',
    ],
    icon: Icons.restaurant_outlined,
  ),
];
