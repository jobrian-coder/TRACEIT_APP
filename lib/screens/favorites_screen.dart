import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/event.dart';
import '../providers/favorites_provider.dart';
import '../services/event_service.dart';
import '../widgets/event_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<Event>> _eventsFuture;
  final EventService _eventService = EventService();

  @override
  void initState() {
    super.initState();
    _eventsFuture = _eventService.fetchEvents();
  }

  Future<void> _refreshEvents() async {
    setState(() {
      _eventsFuture = _eventService.fetchEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = context.watch<FavoritesProvider>();
    final favoriteIds = favoritesProvider.favoriteIds;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
      ),
      body: FutureBuilder<List<Event>>(
        future: _eventsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Failed to load events'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _refreshEvents,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No events available'));
          }

          final allEvents = snapshot.data!;
          final favoriteEvents = allEvents.where((e) => favoriteIds.contains(e.id)).toList();

          if (favoriteEvents.isEmpty) {
            return const Center(
              child: Text('No favorited events yet.'),
            );
          }

          return RefreshIndicator(
            onRefresh: _refreshEvents,
            child: ListView.builder(
              itemCount: favoriteEvents.length,
              itemBuilder: (context, index) {
                return EventCard(event: favoriteEvents[index]);
              },
            ),
          );
        },
      ),
    );
  }
}
