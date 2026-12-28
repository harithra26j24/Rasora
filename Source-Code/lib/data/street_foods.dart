import 'package:flutter/material.dart';

import '../models/street_food.dart';

const List<StreetFoodSpot> kStreetFoodSpots = <StreetFoodSpot>[
  StreetFoodSpot(
    id: 'chaat',
    title: 'Chaat & tangy water',
    cities: 'Delhi • Kolkata • Lucknow • Mumbai',
    signature: 'Sweet-tamarind chutney, mint pani, chaat masala and crisp sev',
    story:
        'The word chaat means "to lick" — a fitting name for snacks built on a punchy balance of tangy, sweet, spicy and crunchy. Pani Puri is assembled to order in seconds so the crisp shell meets icy mint-tamarind water at the exact right moment.',
    exampleDishIds: <String>['pani-puri'],
    icon: Icons.flash_on_outlined,
  ),
  StreetFoodSpot(
    id: 'mumbai-gujarat',
    title: 'Mumbai & Gujarat stalls',
    cities: 'Mumbai • Ahmedabad • Surat',
    signature: 'Buttered pav, spicy mashed bhaji and steamed gram-flour snacks',
    story:
        'Fast, filling and unapologetically buttery: Vada Pav and Pav Bhaji grew out of Mumbai’s busy mill and commuter culture, while steamed Dhokla is a light Gujarat counter staple eaten all day.',
    exampleDishIds: <String>['vada-pav', 'pav-bhaji', 'dhokla'],
    icon: Icons.storefront_outlined,
  ),
  StreetFoodSpot(
    id: 'fried-pastries',
    title: 'Flaky pastries & chilli bites',
    cities: 'Jodhpur • Indore • Vijayawada • Chennai',
    signature: 'Blistered pastry, spiced lentil stuffing and crisp gram-flour coating',
    story:
        'Hot oil and a paper cone define this corner of Indian street food: flaky Kachori with tamarind chutney, potato-stuffed Mirchi Vada and bite-sized Kuzhi Paniyaram cooked in a dimpled iron pan.',
    exampleDishIds: <String>['kachori', 'mirchi-vada', 'kuzhi-paniyaram'],
    icon: Icons.local_fire_department_outlined,
  ),
  StreetFoodSpot(
    id: 'tiffin-counters',
    title: 'South Indian tiffin counters',
    cities: 'Bengaluru • Chennai • Mysuru • Kochi',
    signature: 'Fermented batter, coconut chutney, sambar and frothy filter coffee',
    story:
        'Morning tiffin rooms and pavement counters steam idli, crisp dosa and paniyaram to order, pairing them with thin sambar and coconut chutney before a strong Kumbakonam filter coffee.',
    exampleDishIds: <String>['masala-dosa', 'idli-sambar', 'filter-coffee'],
    icon: Icons.coffee_outlined,
  ),
  StreetFoodSpot(
    id: 'morning-markets',
    title: 'Morning market bowls',
    cities: 'Indore • Bhopal • Patna • Delhi',
    signature: 'Flattened rice, roasted corn, fluffy bhature and sattu-stuffed litti',
    story:
        'Market breakfasts are hearty and quick: Indori Poha with sev, monsoon Bhutte ka Kees, Chole Bhature and Bihari Litti Chokha eaten standing beside the stall with a cup of chai.',
    exampleDishIds: <String>[
      'indori-poha',
      'bhutte-ka-kees',
      'chole-bhature',
      'litti-chokha',
    ],
    icon: Icons.wb_sunny_outlined,
  ),
  StreetFoodSpot(
    id: 'rolls-and-hills',
    title: 'Rolls & hill stalls',
    cities: 'Kolkata • Gangtok • Shimla',
    signature: 'Flaky paratha wraps, steamed momos and warm wheat dumplings',
    story:
        'Kolkata’s kathi roll was invented for eating on the move, Sikkimese momos steam in bamboo racks at hill bus stands, and Himachali Siddu is served hot with ghee and dal on chilly mornings.',
    exampleDishIds: <String>['kathi-roll', 'sikkimese-momos', 'siddu'],
    icon: Icons.ramen_dining_outlined,
  ),
];
