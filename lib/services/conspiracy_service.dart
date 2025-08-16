import '../models/conspiracy.dart';

class ConspiracyService {
  List<Conspiracy> getConspiracies() {
    return [
      Conspiracy(
        id: 'moon_landing',
        name: 'Moon Landing Hoax',
        description: 'The belief that the Apollo Moon landings were faked by the US government.',
        connections: ['flat_earth', 'new_world_order'],
      ),
      Conspiracy(
        id: 'flat_earth',
        name: 'Flat Earth',
        description: 'The belief that the Earth is flat rather than a sphere.',
        connections: ['moon_landing', 'nasa_conspiracy'],
      ),
      Conspiracy(
        id: 'new_world_order',
        name: 'New World Order',
        description: 'A secret totalitarian world government conspiracy.',
        connections: ['moon_landing', 'chemtrails'],
      ),
      Conspiracy(
        id: 'chemtrails',
        name: 'Chemtrails',
        description: 'The belief that governments or other parties are engaged in a secret program to atmospheric spraying.',
        connections: ['new_world_order', 'weather_modification'],
      ),
      Conspiracy(
        id: 'nasa_conspiracy',
        name: 'NASA Conspiracy',
        description: 'Various theories alleging that NASA is hiding evidence of aliens, ancient civilizations on Mars, or other secrets.',
        connections: ['flat_earth'],
      ),
    ];
  }
}