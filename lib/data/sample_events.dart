import '../models/event.dart';

final List<Event> sampleEvents = [
  Event(
    id: '1',
    title: 'Nairobi Tech Meetup',
    dateTime: DateTime.now().add(const Duration(days: 2)),
    location: 'iHub Nairobi',
    imageUrl: 'https://via.placeholder.com/400x200?text=Tech+Meetup',
    price: 15.0,
    category: 'Technology',
    description: 'Join us for an evening of networking and tech talks.',
  ),
  Event(
    id: '2',
    title: 'Open Air Music Festival',
    dateTime: DateTime.now().add(const Duration(days: 10)),
    location: 'Uhuru Gardens',
    imageUrl: 'https://via.placeholder.com/400x200?text=Music+Festival',
    price: 50.0,
    category: 'Music',
    description: 'A full day of live music performances outdoors.',
  ),
  Event(
    id: '3',
    title: 'Premier League Watch Party',
    dateTime: DateTime.now().add(const Duration(days: 4)),
    location: 'K1 Klubhouse',
    imageUrl: 'https://via.placeholder.com/400x200?text=Watch+Party',
    price: 10.0,
    category: 'Sports',
    description: 'Watch the biggest matches of the weekend with fellow fans.',
  ),
  Event(
    id: '4',
    title: 'Stand-Up Comedy Night',
    dateTime: DateTime.now().add(const Duration(days: 7)),
    location: 'Kenya National Theatre',
    imageUrl: 'https://via.placeholder.com/400x200?text=Comedy+Night',
    price: 25.0,
    category: 'Arts',
    description: 'Laugh out loud with the best local comedians.',
  ),
];
