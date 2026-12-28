import '../models/region.dart';

const List<Region> kRegions = <Region>[
  Region(
    id: 'north',
    name: 'North India',
    states: 'Punjab, Haryana, Delhi, Uttar Pradesh',
    intro:
        'Tandoor smoke, wheat flatbreads, mustard greens and slow-simmered gravies define the heartland table.',
    staples: <String>['Wheat', 'Mustard greens', 'Chickpeas', 'Dairy'],
    accentHex: 0xFFC05621,
  ),
  Region(
    id: 'himalayan',
    name: 'Himalayan India',
    states: 'Jammu & Kashmir, Ladakh, Himachal Pradesh, Uttarakhand',
    intro:
        'Cold-climate kitchens rely on warmed spices, yoghurt, dried fruits, walnuts and mountain pulses.',
    staples: <String>['Yoghurt', 'Fennel', 'Walnuts', 'Barley & millets'],
    accentHex: 0xFF2B6CB0,
  ),
  Region(
    id: 'west',
    name: 'West India',
    states: 'Gujarat, Maharashtra, Goa, Rajasthan',
    intro:
        'From fermented steamed snacks and coastal kokum curries to desert dal-baati, the west is wonderfully varied.',
    staples: <String>['Rice & chickpea flour', 'Coconut', 'Kokum', 'Jaggery'],
    accentHex: 0xFFB7791F,
  ),
  Region(
    id: 'central',
    name: 'Central India',
    states: 'Madhya Pradesh, Chhattisgarh',
    intro:
        'Everyday meals celebrate flattened rice, fresh corn, forest greens and humble grains with bold tempering.',
    staples: <String>['Poha', 'Corn', 'Bamboo shoot', 'Small millets'],
    accentHex: 0xFF2F855A,
  ),
  Region(
    id: 'east',
    name: 'East India',
    states: 'West Bengal, Odisha, Bihar, Jharkhand',
    intro:
        'Mustard oil, river fish, panch phoron and sattu give eastern cooking its unmistakable aroma and depth.',
    staples: <String>['Mustard oil', 'River fish', 'Sattu', 'Panch phoron'],
    accentHex: 0xFF9C4221,
  ),
  Region(
    id: 'south',
    name: 'South India',
    states: 'Tamil Nadu, Kerala, Karnataka, Andhra Pradesh, Telangana',
    intro:
        'Fermented rice-and-lentil batters, curry leaves, tamarind and coconut milk anchor the southern table.',
    staples: <String>['Rice', 'Coconut', 'Tamarind', 'Curry leaves'],
    accentHex: 0xFF1F7A6C,
  ),
  Region(
    id: 'northeast',
    name: 'Northeast India',
    states: 'Assam, Meghalaya, Manipur, Nagaland, Sikkim and neighbours',
    intro:
        'Bamboo shoots, fermented aromatics, smoked meats and alkaline khar reflect forest and hill foodways.',
    staples: <String>['Bamboo shoot', 'Fermented fish & soy', 'Khar', 'Smoked chilli'],
    accentHex: 0xFF6B46C1,
  ),
];
