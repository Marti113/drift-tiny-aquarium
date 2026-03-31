class DecorationItem {
  final String id;
  final String name;
  final String imageAsset; // path under assets/decorations/
  final int goldCoinPrice; // 0 if Pearl-only
  final int pearlPrice; // 0 if coin-purchasable
  final bool isPremium;
  final List<String> attractedFishIds; // fish this decoration can attract

  const DecorationItem({
    required this.id,
    required this.name,
    required this.imageAsset,
    this.goldCoinPrice = 0,
    this.pearlPrice = 0,
    this.isPremium = false,
    required this.attractedFishIds,
  });
}

const List<DecorationItem> allDecorations = [
  // --- Standard (Gold Coin) decorations ---
  DecorationItem(
    id: 'coral',
    name: 'Brain Coral',
    imageAsset: 'assets/decorations/coral.png',
    goldCoinPrice: 50,
    attractedFishIds: ['clownfish', 'blue_tang', 'seahorse', 'angelfish', 'mandarin_fish', 'goldfish'],
  ),
  DecorationItem(
    id: 'rock',
    name: 'Mossy Rock',
    imageAsset: 'assets/decorations/rock.png',
    goldCoinPrice: 30,
    attractedFishIds: ['blue_tang', 'pufferfish', 'lionfish', 'octopus', 'starfish', 'crab'],
  ),
  DecorationItem(
    id: 'plant',
    name: 'Kelp Plant',
    imageAsset: 'assets/decorations/plant.png',
    goldCoinPrice: 40,
    attractedFishIds: ['angelfish', 'manta_ray', 'goldfish'],
  ),
  DecorationItem(
    id: 'seagrass',
    name: 'Sea Grass',
    imageAsset: 'assets/decorations/seagrass.png',
    goldCoinPrice: 35,
    attractedFishIds: ['seahorse', 'starfish', 'goldfish'],
  ),
  DecorationItem(
    id: 'treasure_chest',
    name: 'Treasure Chest',
    imageAsset: 'assets/decorations/treasure_chest.png',
    goldCoinPrice: 80,
    attractedFishIds: ['pufferfish', 'octopus', 'crab'],
  ),
  DecorationItem(
    id: 'anemone',
    name: 'Sea Anemone',
    imageAsset: 'assets/decorations/anemone.png',
    goldCoinPrice: 60,
    attractedFishIds: ['clownfish', 'mandarin_fish'],
  ),
  // --- Premium (Pearl) decorations ---
  DecorationItem(
    id: 'sunken_ship',
    name: 'Sunken Ship',
    imageAsset: 'assets/decorations/sunken_ship.png',
    pearlPrice: 5,
    isPremium: true,
    attractedFishIds: ['lionfish', 'octopus', 'bioluminescent_eel', 'manta_ray', 'dragon_fish'],
  ),
  DecorationItem(
    id: 'glowing_lamp',
    name: 'Glowing Lamp',
    imageAsset: 'assets/decorations/glowing_lamp.png',
    pearlPrice: 3,
    isPremium: true,
    attractedFishIds: ['jellyfish', 'bioluminescent_eel'],
  ),
  DecorationItem(
    id: 'jellyfish_column',
    name: 'Jellyfish Column',
    imageAsset: 'assets/decorations/jellyfish_column.png',
    pearlPrice: 4,
    isPremium: true,
    attractedFishIds: ['jellyfish'],
  ),
  DecorationItem(
    id: 'dragon_statue',
    name: 'Dragon Statue',
    imageAsset: 'assets/decorations/dragon_statue.png',
    pearlPrice: 8,
    isPremium: true,
    attractedFishIds: ['dragon_fish'],
  ),
];
