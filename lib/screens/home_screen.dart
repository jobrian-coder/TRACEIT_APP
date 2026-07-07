// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/event.dart';
import '../services/event_service.dart';
import '../widgets/event_card.dart';
import '../data/sample_events.dart'; // import mock data for trending section
import '../providers/favorites_provider.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Event>> _eventsFuture;
  final EventService _eventService = EventService();
  String? _selectedCategory;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _eventsFuture = _eventService.fetchEvents();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadEvents() {
    setState(() {
      _eventsFuture = _eventService.fetchEvents(
        search: _searchController.text,
        category: _selectedCategory,
      );
    });
  }

  Future<void> _refreshEvents() async {
    _loadEvents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refreshEvents,
          child: CustomScrollView(
            slivers: [
              // 1. StubHub-Style Navy Hero Header
              SliverToBoxAdapter(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF0A1E3D), // Deep dark navy
                        Color(0xFF002C6C), // Royal navy blue
                        Color(0xFF1E3A8A), // Royal blue accent
                        Color(0xFF4A124C), // Purple highlight for vibrant premium touch
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'traceit',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1.5,
                                ),
                          ),
                          const Icon(Icons.notifications_outlined, color: Colors.white),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Find your tickets.',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                            ),
                      ),
                      Text(
                        '10 million+ events live right now.',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.white70,
                              fontWeight: FontWeight.w400,
                            ),
                      ),
                      const SizedBox(height: 18),
                      // Identical styled Search Bar routing to Search Screen
                      TextField(
                        readOnly: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SearchScreen(),
                            ),
                          );
                        },
                        decoration: InputDecoration(
                          hintText: 'Search by artist, venue or city...',
                          hintStyle: TextStyle(color: Colors.grey[500]),
                          prefixIcon: Icon(Icons.search, color: Theme.of(context).colorScheme.primary),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(vertical: 0),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 2. Circular Categories Quick Links
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: SizedBox(
                    height: 110,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        _buildCategoryIcon(context, 'Concerts', 'Music', Icons.music_note, Colors.pink),
                        _buildCategoryIcon(context, 'Sports', 'Sports', Icons.sports_football, Colors.teal),
                        _buildCategoryIcon(context, 'Theater', 'Arts', Icons.palette, Colors.orange),
                        _buildCategoryIcon(context, 'Comedy', 'Arts', Icons.sentiment_very_satisfied, Colors.indigo),
                        _buildCategoryIcon(context, 'Festivals', 'General', Icons.local_activity, Colors.red),
                      ],
                    ),
                  ),
                ),
              ),

              // 3. Horizontal Trending Section (Using Mock Dummy Data)
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 24.0, bottom: 12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Trending Events',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SearchScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'See all',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 255,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: sampleEvents.length,
                        itemBuilder: (context, index) {
                          return EventCard.horizontal(event: sampleEvents[index]);
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // 5. Recommended List Section (Using Backend API Data)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 28.0, bottom: 8.0),
                  child: Text(
                    'Recommended Favorites',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
              ),

              // FutureBuilder events list
              FutureBuilder<List<Event>>(
                future: _eventsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(40.0),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('Failed to load events'),
                              const SizedBox(height: 12),
                              ElevatedButton(
                                onPressed: _refreshEvents,
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                     return const SliverToBoxAdapter(
                       child: Center(
                         child: Padding(
                           padding: EdgeInsets.all(40.0),
                           child: Text('No events available'),
                         ),
                       ),
                     );
                  }

                  final events = snapshot.data!;
                  return Consumer<FavoritesProvider>(
                    builder: (context, favoritesProvider, child) {
                      final favoriteEvents = events.where((e) => favoritesProvider.isFavorite(e.id)).toList();
                      final otherEvents = events.where((e) => !favoritesProvider.isFavorite(e.id)).toList();
                      final combinedEvents = [...favoriteEvents, ...otherEvents];

                      return SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            return EventCard(event: combinedEvents[index]);
                          },
                          childCount: combinedEvents.length,
                        ),
                      );
                    },
                  );
                },
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 32),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryIcon(BuildContext context, String label, String backendCategory, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SearchScreen(initialCategory: backendCategory),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 20.0),
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 26,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
