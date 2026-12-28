import 'package:flutter/material.dart';

import '../models/regional_variety.dart';

const List<RegionalVariety> kRegionalVarieties = <RegionalVariety>[
  RegionalVariety(
    regionId: 'north',
    title: 'North India',
    staple: 'Wheat, chickpeas and winter greens',
    fat: 'Ghee, butter and mustard oil',
    signature: 'Tandoor charring, garam masala, kasuri methi',
    note:
        'From Delhi tandoors to Punjabi saag and Awadhi dum cooking, northern food is wheat-based, robustly spiced and enriched with dairy.',
    exampleDishIds: <String>[
      'butter-chicken',
      'sarson-ka-saag',
      'chole-bhature',
      'awadhi-biryani',
      'gulab-jamun',
    ],
    icon: Icons.local_fire_department_outlined,
  ),
  RegionalVariety(
    regionId: 'himalayan',
    title: 'Himalayan India',
    staple: 'Wheat, buckwheat, barley, dried beans',
    fat: 'Ghee and mustard oil',
    signature: 'Black cardamom, Kashmiri chilli, slow simmering',
    note:
        'Cold-climate kitchens rely on warming spice blends, dried greens, fermented foods and steam-cooked wheat dumplings like Siddu.',
    exampleDishIds: <String>[
      'rogan-josh',
      'kashmiri-yakhni',
      'siddu',
      'aloo-ke-gutke',
    ],
    icon: Icons.ac_unit_outlined,
  ),
  RegionalVariety(
    regionId: 'west',
    title: 'West India',
    staple: 'Millets (jowar, bajra), rice, gram flour',
    fat: 'Groundnut oil, coconut oil and ghee',
    signature: 'Kokum, curry leaves, hing, sweet-sour balance',
    note:
        'Gujarati and Maharashtrian tables pair steamed dhokla and undhiyu with tangy tamarind or kokum, while coastal Goa cooks coconut and chilli fish curries.',
    exampleDishIds: <String>[
      'dhokla',
      'undhiyu',
      'vada-pav',
      'goan-fish-curry',
      'shrikhand',
      'modak',
    ],
    icon: Icons.waves_outlined,
  ),
  RegionalVariety(
    regionId: 'central',
    title: 'Central India',
    staple: 'Poha (flattened rice), millets, wheat',
    fat: 'Ghee and mustard oil',
    signature: 'Curry leaves, mustard seed, roasted corn',
    note:
        'Indori and Chhattisgarhi home cooking makes light, everyday meals from flattened rice, fresh corn and rice-lentil dumplings.',
    exampleDishIds: <String>[
      'indori-poha',
      'bhutte-ka-kees',
      'chhattisgarhi-bari',
      'dal-baati-churma',
    ],
    icon: Icons.grain_outlined,
  ),
  RegionalVariety(
    regionId: 'east',
    title: 'East India',
    staple: 'Rice, mustard greens, river fish',
    fat: 'Pungent mustard oil',
    signature: 'Panch phoron, poppy seed, light jhol gravies',
    note:
        'Bengali and Bihari kitchens balance the heat of mustard oil with delicate fish stews, vegetable dalma and milk-based chhena sweets.',
    exampleDishIds: <String>[
      'machher-jhol',
      'dalma',
      'litti-chokha',
      'shondesh',
      'rasgulla',
    ],
    icon: Icons.water_outlined,
  ),
  RegionalVariety(
    regionId: 'south',
    title: 'South India',
    staple: 'Rice, lentils, coconut',
    fat: 'Coconut oil, sesame oil and ghee',
    signature: 'Curry leaves, tamarind, black pepper, fermentation',
    note:
        'Overnight-fermented rice-lentil batters, sambar, coconut stews and filter coffee define a cuisine that is at once tangy, aromatic and deeply regional.',
    exampleDishIds: <String>[
      'idli-sambar',
      'masala-dosa',
      'appam-stew',
      'avial',
      'chettinad-chicken',
      'filter-coffee',
      'palkova',
    ],
    icon: Icons.eco_outlined,
  ),
  RegionalVariety(
    regionId: 'northeast',
    title: 'Northeast India',
    staple: 'Sticky and aromatic rice, bamboo shoot, taro',
    fat: 'Mustard oil, perilla and pork fat',
    signature: 'Fermented soy and bamboo, bhut jolokia, smoking',
    note:
        'Hill and valley cuisines celebrate fermentation, smoked meats, bamboo shoots and herbal flavourings with far less oil than mainland gravies.',
    exampleDishIds: <String>[
      'assamese-khar',
      'manipuri-eromba',
      'naga-bamboo-pork',
      'sikkimese-momos',
      'pitha',
    ],
    icon: Icons.park_outlined,
  ),
];
