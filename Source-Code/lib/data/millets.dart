import 'package:flutter/material.dart';

import '../models/millet_variety.dart';

const List<MilletVariety> kMilletVarieties = <MilletVariety>[
  MilletVariety(
    id: 'finger-millet',
    name: 'Finger millet',
    localNames: 'Ragi • Nachni • Kezhvaragu',
    regions: 'Karnataka, Tamil Nadu, Maharashtra',
    character: 'Earthy, nutty, deep brown; sets into soft balls when stirred with hot water.',
    story:
        'Ragi is one of the oldest cultivated millets in South India and a daily staple in Karnataka farmhouses. It is steamed into ragi mudde, roasted into flour for malt drinks, or ground into porridge.',
    exampleDishIds: <String>['ragi-mudde'],
    icon: Icons.grain_outlined,
  ),
  MilletVariety(
    id: 'foxtail-millet',
    name: 'Foxtail millet',
    localNames: 'Thinai • Kangni • Navane',
    regions: 'Tamil Nadu, Karnataka, Andhra Pradesh',
    character: 'Delicate, mildly sweet grains that cook like fine rice.',
    story:
        'Thinai appears in ancient Tamil literature and is still favoured for fasting and temple pongal. Its small golden grains absorb ghee, pepper and curry leaves beautifully.',
    exampleDishIds: <String>['foxtail-millet-pongal'],
    icon: Icons.eco_outlined,
  ),
  MilletVariety(
    id: 'pearl-millet',
    name: 'Pearl millet',
    localNames: 'Bajra • Sajje • Kambu',
    regions: 'Rajasthan, Haryana, Gujarat, Tamil Nadu',
    character: 'Robust, slightly sweet and warming; best suited to hearty flatbreads.',
    story:
        'Bajra thrives in arid north-western fields and is the classic winter grain of the Thar region. Warm bajra roti brushed with ghee is traditionally paired with mustard greens.',
    exampleDishIds: <String>['bajra-roti'],
    icon: Icons.wb_sunny_outlined,
  ),
  MilletVariety(
    id: 'sorghum',
    name: 'Sorghum',
    localNames: 'Jowar • Jola • Juar',
    regions: 'Maharashtra, Karnataka, Madhya Pradesh',
    character: 'Mild and slightly sweet, with a soft dough that pats into rustic flatbreads.',
    story:
        'Hardy jowar is a dryland staple across Deccan villages. Its flour makes bhakri and roti that are torn by hand and eaten with thecha, pithla or curd.',
    exampleDishIds: <String>['jowar-bhakri'],
    icon: Icons.bakery_dining_outlined,
  ),
  MilletVariety(
    id: 'little-and-kodo',
    name: 'Little & kodo millets',
    localNames: 'Samai • Kodo • Arikelu',
    regions: 'Karnataka, Tamil Nadu, Uttarakhand hills',
    character: 'Tiny, quick-cooking grains that turn fluffy in upma or porridge-soft in khichdi.',
    story:
        'Samai and kodo are small-grain millets valued in both southern breakfasts and Himalayan hill kitchens. They cook fast, take on mustard-seed tempering and make light one-pot meals.',
    exampleDishIds: <String>['little-millet-upma', 'kodo-millet-khichdi'],
    icon: Icons.soup_kitchen_outlined,
  ),
];
