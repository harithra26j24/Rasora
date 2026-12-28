import '../models/spice.dart';

const List<Spice> kSpices = <Spice>[
  Spice(
    id: 'cardamom',
    name: 'Cardamom',
    localName: 'Elaichi',
    origin: 'Western Ghats of Kerala, Karnataka and Tamil Nadu',
    flavour: 'Floral, citrusy and gently eucalyptus-like',
    role:
        'The "queen of spices" perfumes biryanis, milk sweets and filter coffee. Smaller black cardamom brings a smoky note to slow-cooked meat curries.',
    exampleDishIds: <String>[
      'awadhi-biryani',
      'hyderabadi-biryani',
      'filter-coffee',
      'shondesh',
      'ven-pongal',
    ],
    accentHex: 0xFF2F855A,
  ),
  Spice(
    id: 'cumin',
    name: 'Cumin',
    localName: 'Jeera',
    origin: 'Widely cultivated across India; central to everyday cooking',
    flavour: 'Earthy, nutty and warming when dry-roasted',
    role:
        'Bloomed whole in hot ghee or oil as a tempering, or roasted and ground into masalas, jeera anchors dals, vegetable stir-fries and rice dishes.',
    exampleDishIds: <String>[
      'indori-poha',
      'ven-pongal',
      'dal-baati-churma',
      'siddu',
    ],
    accentHex: 0xFF975A16,
  ),
  Spice(
    id: 'mustard',
    name: 'Mustard seed',
    localName: 'Rai / Sarson',
    origin: 'Punjab, Bengal, Odisha and Assam',
    flavour: 'Pungent and nutty when popped in hot oil',
    role:
        'Small dark seeds crackle in tadka across eastern and southern kitchens; the greens become Punjab’s sarson ka saag and the oil is Bengal’s signature cooking medium.',
    exampleDishIds: <String>[
      'machher-jhol',
      'aloo-ke-gutke',
      'sarson-ka-saag',
      'indori-poha',
      'dalma',
    ],
    accentHex: 0xFFB7791F,
  ),
  Spice(
    id: 'turmeric',
    name: 'Turmeric',
    localName: 'Haldi',
    origin: 'South and Southeast Asia; grown across India',
    flavour: 'Earthy, slightly bitter and peppery with a golden colour',
    role:
        'A near-universal ingredient in dals, curries and pickles, valued as much for its colour and warmth as for its traditional household uses.',
    exampleDishIds: <String>[
      'goan-fish-curry',
      'machher-jhol',
      'aloo-ke-gutke',
      'avial',
      'dalma',
    ],
    accentHex: 0xFFD69E2E,
  ),
  Spice(
    id: 'black-pepper',
    name: 'Black pepper',
    localName: 'Kali Mirch',
    origin: 'Malabar Coast, Kerala',
    flavour: 'Sharp, piney heat with a lingering woody finish',
    role:
        'The original "black gold" of the spice trade; central to Chettinad masalas, Tamil pepper broths, rasam and ghee-rich Ven Pongal.',
    exampleDishIds: <String>[
      'chettinad-chicken',
      'ven-pongal',
      'kanchipuram-idli',
      'naga-bamboo-pork',
    ],
    accentHex: 0xFF4A5568,
  ),
  Spice(
    id: 'coriander',
    name: 'Coriander',
    localName: 'Dhania',
    origin: 'Grown across India since antiquity',
    flavour: 'Seeds are mellow and citrusy; fresh leaves are bright and herbal',
    role:
        'The most-used spice in Indian kitchens: roasted seeds form the bulk of ground masalas while chopped leaves finish curries, chutneys and street food.',
    exampleDishIds: <String>[
      'chettinad-chicken',
      'goan-fish-curry',
      'aloo-ke-gutke',
      'dhokla',
    ],
    accentHex: 0xFF38A169,
  ),
  Spice(
    id: 'fennel',
    name: 'Fennel',
    localName: 'Saunf',
    origin: 'Kashmir and North India, also chewed as a digestive',
    flavour: 'Sweet, anise-like and cooling',
    role:
        'A signature of Kashmiri wazwan and Awadhi cooking, where it balances rich meat gravies and is also served toasted after meals.',
    exampleDishIds: <String>[
      'rogan-josh',
      'kashmiri-yakhni',
      'awadhi-biryani',
    ],
    accentHex: 0xFF68D391,
  ),
  Spice(
    id: 'cloves-cinnamon',
    name: 'Cloves & cinnamon',
    localName: 'Laung & Dalchini',
    origin: 'Cloves from the Malabar & Coromandel coasts; cinnamon from Kerala',
    flavour: 'Sweet, fragrant and warmly astringent',
    role:
        'Whole spices added to hot ghee or layered into biryanis and slow-cooked meats, and ground into garam masala and festive milk sweets.',
    exampleDishIds: <String>[
      'awadhi-biryani',
      'hyderabadi-biryani',
      'rogan-josh',
      'palkova',
    ],
    accentHex: 0xFF9C4221,
  ),
  Spice(
    id: 'kashmiri-chilli',
    name: 'Kashmiri chilli',
    localName: 'Kashmiri Mirch',
    origin: 'Kashmir valley; Byadgi chillies in Goa and Karnataka',
    flavour: 'Mild heat with a deep ruby-red colour and fruity sweetness',
    role:
        'Prized for colour rather than fire, giving Rogan Josh and Murgh Makhani their signature hue without overwhelming the gravy.',
    exampleDishIds: <String>[
      'rogan-josh',
      'butter-chicken',
      'goan-fish-curry',
    ],
    accentHex: 0xFFC53030,
  ),
  Spice(
    id: 'asafoetida',
    name: 'Asafoetida',
    localName: 'Hing',
    origin: 'Dried resin used across North, West and South India',
    flavour: 'Sharp and sulfurous raw; mellow, garlic-like once bloomed in oil',
    role:
        'A pinch in hot fat gives dals, sambar and temple cooking a savoury depth, and is essential in recipes that avoid onion and garlic.',
    exampleDishIds: <String>[
      'idli-sambar',
      'adai',
      'sundal',
      'dalma',
    ],
    accentHex: 0xFFB7791F,
  ),
  Spice(
    id: 'fenugreek',
    name: 'Fenugreek',
    localName: 'Kasuri Methi',
    origin: 'Dried leaves of Kasur, Punjab, and seeds across India',
    flavour: 'Bittersweet, slightly maple-like and savoury',
    role:
        'Crushed dried leaves are rubbed into creamy makhani gravies at the end of cooking; seeds and fresh leaves season breads and Gujarati muthiya.',
    exampleDishIds: <String>['butter-chicken', 'undhiyu'],
    accentHex: 0xFF2F855A,
  ),
  Spice(
    id: 'saffron',
    name: 'Saffron',
    localName: 'Kesar',
    origin: 'Pampore, Kashmir',
    flavour: 'Honeyed, floral and delicately hay-like',
    role:
        'A few strands steeped in warm milk lend biryanis, kheer, Shondesh and Palkova their golden colour and luxurious aroma.',
    exampleDishIds: <String>[
      'awadhi-biryani',
      'hyderabadi-biryani',
      'shondesh',
      'palkova',
    ],
    accentHex: 0xFFDD6B20,
  ),
  Spice(
    id: 'souring',
    name: 'Tamarind & kokum',
    localName: 'Imli & Kokum',
    origin: 'Tamarind across the south; kokum along the Konkan and Goa coast',
    flavour: 'Fruity, tangy sourness',
    role:
        'The sour backbone of sambar, Goan fish curry and coastal gravies, balancing coconut milk, chillies and lentils.',
    exampleDishIds: <String>[
      'goan-fish-curry',
      'idli-sambar',
      'sundal',
    ],
    accentHex: 0xFF805AD5,
  ),
];
