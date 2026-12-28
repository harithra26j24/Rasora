import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../state/app_state.dart';
import 'discover_screen.dart';
import 'favourites_screen.dart';
import 'methods_screen.dart';
import 'regions_screen.dart';
import 'settings_screen.dart';

class Shell extends StatefulWidget {
  const Shell({super.key, required this.state, required this.repository});

  final AppState state;
  final RasoraRepository repository;

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _index = 0;

  static const List<String> _titles = <String>[
    'Discover',
    'Regions',
    'Methods',
    'Favourites',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: IndexedStack(
        index: _index,
        children: <Widget>[
          DiscoverScreen(state: widget.state, repository: widget.repository),
          RegionsScreen(state: widget.state, repository: widget.repository),
          MethodsScreen(state: widget.state, repository: widget.repository),
          FavouritesScreen(state: widget.state, repository: widget.repository),
          SettingsScreen(state: widget.state, repository: widget.repository),
        ],
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: widget.state,
        builder: (context, _) {
          final count = widget.state.favourites.length;
          Widget favouriteIcon({required bool selected}) {
            final icon = Icon(selected ? Icons.favorite : Icons.favorite_border);
            return count == 0 ? icon : Badge(label: Text('$count'), child: icon);
          }
          return NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (index) => setState(() => _index = index),
            destinations: <NavigationDestination>[
              const NavigationDestination(
                icon: Icon(Icons.explore_outlined),
                selectedIcon: Icon(Icons.explore),
                label: 'Discover',
              ),
              const NavigationDestination(
                icon: Icon(Icons.map_outlined),
                selectedIcon: Icon(Icons.map),
                label: 'Regions',
              ),
              const NavigationDestination(
                icon: Icon(Icons.local_fire_department_outlined),
                selectedIcon: Icon(Icons.local_fire_department),
                label: 'Methods',
              ),
              NavigationDestination(
                icon: favouriteIcon(selected: false),
                selectedIcon: favouriteIcon(selected: true),
                label: 'Favourites',
              ),
              const NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
          );
        },
      ),
    );
  }
}
