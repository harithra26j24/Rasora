import 'package:flutter/material.dart';

import '../models/cooking_method.dart';

const List<CookingMethod> kMethods = <CookingMethod>[
  CookingMethod(
    id: 'tandoor',
    name: 'Tandoor & clay oven',
    origin: 'Indus Valley and northwestern traditions',
    summary: 'High, dry heat from a bell-shaped clay oven fired with wood or charcoal.',
    howItWorks:
        'A deep earthen oven heats to fierce temperatures so marinated foods char outside while staying juicy inside, and flatbreads blister against its inner walls.',
    exampleDishIds: <String>['butter-chicken'],
    icon: Icons.local_fire_department_outlined,
  ),
  CookingMethod(
    id: 'dum',
    name: 'Dum (sealed-pot cooking)',
    origin: 'Refined in medieval royal kitchens of Lucknow and Hyderabad',
    summary: 'Layers of rice, meat and aromatics cooked slowly in their own steam.',
    howItWorks:
        'A heavy handi is sealed with dough and set over the weakest embers. Trapped steam rises, penetrates every layer and marries saffron, kewra and fried onions into the grains.',
    exampleDishIds: <String>['awadhi-biryani', 'hyderabadi-biryani'],
    icon: Icons.soup_kitchen_outlined,
  ),
  CookingMethod(
    id: 'pit-ember',
    name: 'Pit & ember roasting',
    origin: 'Village hearths across Rajasthan, Bihar and the Northeast',
    summary: 'Food buried in coals or suspended above a smouldering fire.',
    howItWorks:
        'Clay pots are covered with glowing dung cakes or wood embers, giving gentle all-around heat. Direct ember roasting also smokes and crisps stuffed breads and meats.',
    exampleDishIds: <String>[
      'undhiyu',
      'litti-chokha',
      'naga-bamboo-pork',
    ],
    icon: Icons.outdoor_grill_outlined,
  ),
  CookingMethod(
    id: 'steaming',
    name: 'Leaf-lined steaming',
    origin: 'Ancient across South, West and Himalayan India',
    summary: 'Batter or dough set in banana leaves, clay cups or perforated trays over boiling water.',
    howItWorks:
        'Moist heat cooks delicate fermented batters without browning them, while banana leaves impart a subtle aroma and keep the cakes tender.',
    exampleDishIds: <String>[
      'idli-sambar',
      'dhokla',
      'kanchipuram-idli',
      'siddu',
      'kuzhi-paniyaram',
      'chhattisgarhi-bari',
    ],
    icon: Icons.air_outlined,
  ),
  CookingMethod(
    id: 'fermentation',
    name: 'Natural fermentation',
    origin: 'South and West Indian household traditions',
    summary: 'Rice and lentil batters left overnight to rise through wild yeasts and lactobacilli.',
    howItWorks:
        'Soaked grains are ground and rested in a warm pot. Natural microflora leaven the batter, adding tang, airy texture and better digestibility before steaming or griddle-cooking.',
    exampleDishIds: <String>[
      'idli-sambar',
      'masala-dosa',
      'appam-stew',
      'dhokla',
      'kuzhi-paniyaram',
    ],
    icon: Icons.science_outlined,
  ),
  CookingMethod(
    id: 'stone-grinding',
    name: 'Stone grinding & spice roasting',
    origin: 'Every regional kitchen, from the sil-batta to the ammi kallu',
    summary: 'Whole spices dry-roasted and ground fresh on stone with soaked lentils or coconut.',
    howItWorks:
        'Roasting releases volatile oils; stone grinding keeps the paste cool and coarse, producing the layered masalas behind Chettinad curries, sambar and coastal fish gravies.',
    exampleDishIds: <String>[
      'chettinad-chicken',
      'goan-fish-curry',
      'idli-sambar',
    ],
    icon: Icons.grain_outlined,
  ),
  CookingMethod(
    id: 'clay-simmer',
    name: 'Clay-pot simmering',
    origin: 'Pan-Indian earthenware (matka, handi, chatti) cooking',
    summary: 'Long, gentle cooking in porous earthenware that circulates steam and holds warmth.',
    howItWorks:
        'Unglazed clay absorbs a little water and releases it slowly, keeping curries and dals moist while lending a faint earthy aroma and softening tough cuts of meat.',
    exampleDishIds: <String>[
      'rogan-josh',
      'kashmiri-yakhni',
      'dalma',
      'machher-jhol',
    ],
    icon: Icons.thermostat_outlined,
  ),
  CookingMethod(
    id: 'tempering',
    name: 'Tempering (tadka / chaunk)',
    origin: 'A foundational technique across every Indian region',
    summary: 'Blooming whole spices and aromatics in hot oil or ghee, then pouring over a dish.',
    howItWorks:
        'Mustard seeds pop, curry leaves crackle and cumin turns fragrant in seconds, infusing the fat with aroma that is then folded through dal, poha, curries or salads.',
    exampleDishIds: <String>[
      'indori-poha',
      'aloo-ke-gutke',
      'ven-pongal',
      'sundal',
    ],
    icon: Icons.bolt_outlined,
  ),
  CookingMethod(
    id: 'khar',
    name: 'Alkaline (khar) cooking',
    origin: 'Assamese and Northeast Indian kitchens',
    summary: 'Using a mild alkali extracted from burnt banana skins or wood ash.',
    howItWorks:
        'The alkaline liquid is steeped with raw papaya, green banana or pulses to soften fibres, deepen colour and create a distinctive earthy, gently bitter flavour.',
    exampleDishIds: <String>['assamese-khar'],
    icon: Icons.chemistry_outlined,
  ),
  CookingMethod(
    id: 'milk-reduction',
    name: 'Slow milk reduction',
    origin: 'Bengal, Tamil Nadu and North Indian sweet-making',
    summary: 'Simmering full-cream milk for hours until it thickens into curds or khoya.',
    howItWorks:
        'Constant stirring over low heat evaporates water and caramelises milk solids; sugar and cardamom are added near the end to make Shondesh, Palkova or khoya-based sweets.',
    exampleDishIds: <String>['shondesh', 'palkova'],
    icon: Icons.icecream_outlined,
  ),
];
