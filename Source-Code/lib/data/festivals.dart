import 'package:flutter/material.dart';

import '../models/festival.dart';

const List<Festival> kFestivals = <Festival>[
  Festival(
    id: 'pongal',
    name: 'Pongal & Makar Sankranti',
    when: 'January • Tamil Nadu and across India',
    summary: 'Harvest thanksgiving marked by new rice, jaggery and temple offerings.',
    traditions:
        'Families boil the season’s first rice with milk and jaggery in a decorated pot until it overflows, then share Ven Pongal with sambar and chutney. Temple Sundal and milk sweets such as Palkova are distributed to neighbours.',
    exampleDishIds: <String>['ven-pongal', 'sundal', 'palkova'],
    icon: Icons.wb_sunny_outlined,
  ),
  Festival(
    id: 'onam',
    name: 'Onam',
    when: 'August–September • Kerala',
    summary: 'A grand banana-leaf feast celebrating the harvest and King Mahabali.',
    traditions:
        'The Onam sadya lays out rice, sambar, Avial, thoran, pachadi, pickles and payasam in a ceremonial sequence. Appam and mild coconut-milk stews are also prepared in many homes for the ten-day festival.',
    exampleDishIds: <String>['avial', 'appam-stew'],
    icon: Icons.eco_outlined,
  ),
  Festival(
    id: 'diwali',
    name: 'Diwali',
    when: 'October–November • Pan-India',
    summary: 'The festival of lights, with shared sweets, savoury snacks and family feasts.',
    traditions:
        'Houses fill with boxes of Shondesh, Palkova and other milk sweets, while savouries such as Dhokla and Chole Bhature are served to visiting relatives. Rich celebratory mains like Butter Chicken often anchor the evening meal.',
    exampleDishIds: <String>[
      'shondesh',
      'palkova',
      'dhokla',
      'chole-bhature',
      'butter-chicken',
    ],
    icon: Icons.lightbulb_outline,
  ),
  Festival(
    id: 'lohri',
    name: 'Lohri & Basant Panchami',
    when: 'January–February • Punjab, Himachal and North India',
    summary: 'Winter harvest festivals centred on the glowing bonfire and seasonal greens.',
    traditions:
        'Around the Lohri fire, families share sesame and jaggery sweets, roasted peanuts and Punjabi winter staples: Sarson ka Saag with Makki ki Roti, topped with a generous knob of ghee. Himachali Siddu is another cold-season favourite.',
    exampleDishIds: <String>['sarson-ka-saag', 'siddu'],
    icon: Icons.local_fire_department_outlined,
  ),
  Festival(
    id: 'eid',
    name: 'Eid & Ramadan Iftar',
    when: 'Ramadan and Shawwal • Pan-India',
    summary: 'Slow-cooked biryanis, aromatic curries and sweets for breaking the fast.',
    traditions:
        'Iftar tables often begin with dates and light drinks before moving to slow-sealed dum biryanis, Yakhni and other gently spiced meat dishes. Awadhi and Hyderabadi biryanis are centrepieces of the Eid feast shared with family and neighbours.',
    exampleDishIds: <String>[
      'awadhi-biryani',
      'hyderabadi-biryani',
      'kashmiri-yakhni',
    ],
    icon: Icons.nightlight_outlined,
  ),
  Festival(
    id: 'navaratri',
    name: 'Navaratri & Dussehra',
    when: 'September–October • Tamil Nadu, Gujarat and Karnataka',
    summary: 'Nine nights of temple offerings, fasting foods and vibrant gatherings.',
    traditions:
        'Each evening brings a different temple Sundal of chickpeas, horse gram or green gram, tempered with coconut and curry leaves. Kanchipuram Idli and fermented tiffins are offered during temple festivities, while Gujarat celebrates with Undhiyu.',
    exampleDishIds: <String>[
      'sundal',
      'kanchipuram-idli',
      'undhiyu',
      'masala-dosa',
    ],
    icon: Icons.celebration_outlined,
  ),
  Festival(
    id: 'holi',
    name: 'Holi',
    when: 'March • North India and nationwide',
    summary: 'Colour, music and shared plates of festive sweets and snacks.',
    traditions:
        'Alongside thandai and gujiya, households prepare and exchange milk-based sweets such as Palkova and Shondesh, and set out fried savouries and chaat for the crowd of visiting friends and family.',
    exampleDishIds: <String>['palkova', 'shondesh', 'dhokla'],
    icon: Icons.palette_outlined,
  ),
  Festival(
    id: 'bihu',
    name: 'Bihu',
    when: 'April and January • Assam',
    summary: 'Rongali Bihu welcomes the planting season with rice cakes and feasts.',
    traditions:
        'Assamese kitchens prepare pitha (rice cakes) and traditional Khar made with alkaline banana-ash extract, served alongside rice and mustard-oil preparations as neighbours gather for music and dancing.',
    exampleDishIds: <String>['assamese-khar'],
    icon: Icons.eco_outlined,
  ),
  Festival(
    id: 'hornbill',
    name: 'Hornbill Festival',
    when: 'December • Nagaland',
    summary: 'Smoked meats, bamboo shoots and fermented flavours of the Naga hills.',
    traditions:
        'Village stalls and family feasts showcase smoked pork cooked with tender bamboo shoots, fiery local chillies and fermented soy, celebrating the many Naga food traditions alongside crafts and music.',
    exampleDishIds: <String>['naga-bamboo-pork', 'manipuri-eromba'],
    icon: Icons.outdoor_grill_outlined,
  ),
];
