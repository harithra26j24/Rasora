import 'package:flutter/material.dart';

import '../models/sweet_tradition.dart';

const List<SweetTradition> kSweetTraditions = <SweetTradition>[
  SweetTradition(
    id: 'milk-chhena',
    title: 'Reduced milk & fresh chhena',
    base: 'Full-cream milk, khoya and fresh curdled cheese',
    technique: 'Slow reduction and gentle simmering',
    story:
        'The backbone of many Indian sweets: milk is cooked down until its proteins turn grainy (Palkova) or kneaded into soft chhena for spongy Rasgulla and delicate Bengali Shondesh.',
    exampleDishIds: <String>['palkova', 'shondesh', 'rasgulla'],
    icon: Icons.local_dining_outlined,
  ),
  SweetTradition(
    id: 'syrup-ghee',
    title: 'Syrup-soaked & ghee-roasted',
    base: 'Khoya dumplings, winter carrots and warm syrup',
    technique: 'Frying or patient slow-cooking, then soaking',
    story:
        'Gulab Jamun drinks up rose-cardamom syrup until it melts on the tongue, while Gajar ka Halwa turns red winter carrots silky through long simmering in milk and a final spoonful of ghee.',
    exampleDishIds: <String>['gulab-jamun', 'gajar-ka-halwa'],
    icon: Icons.local_fire_department_outlined,
  ),
  SweetTradition(
    id: 'flour-fudge',
    title: 'Roasted gram flour fudge',
    base: 'Besan, sugar and generous ghee',
    technique: 'Dry-roasting, syrup binding and setting',
    story:
        'Mysore Pak was born in the Mysore royal kitchens: roasted chickpea flour is bound with hot sugar syrup and warm ghee until it sets into an aromatic, porous square that dissolves in the mouth.',
    exampleDishIds: <String>['mysore-pak'],
    icon: Icons.grid_view_outlined,
  ),
  SweetTradition(
    id: 'curd-saffron',
    title: 'Strained curd & saffron',
    base: 'Hung yoghurt, saffron and cardamom',
    technique: 'Overnight draining and whisking',
    story:
        'Shrikhand begins with curd tied in muslin until thick and creamy, then whipped with sugar, saffron milk and nuts — a cooling sweet served with puri at Maharashtrian and Gujarati gatherings.',
    exampleDishIds: <String>['shrikhand'],
    icon: Icons.water_drop_outlined,
  ),
  SweetTradition(
    id: 'jaggery-rice',
    title: 'Jaggery, rice & coconut',
    base: 'Rice flour, coconut, jaggery and milk',
    technique: 'Steaming, griddle-cooking and slow simmering',
    story:
        'Temple and harvest sweets lean on the earthy sweetness of jaggery: payasam simmers milk and rice for Onam, modak wraps coconut-jaggery in pleated rice dough for Ganesha, and Assamese pitha fills rice cakes for Bihu.',
    exampleDishIds: <String>['payasam', 'modak', 'pitha'],
    icon: Icons.eco_outlined,
  ),
];
