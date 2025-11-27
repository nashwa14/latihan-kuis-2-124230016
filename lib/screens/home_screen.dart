import 'package:flutter/material.dart';
import '/services/api_service.dart';
import '/models/amiibo.dart';
import '/services/favorite_service.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool loading = true;
  List<Amiibo> items = [];
  List<Amiibo> favorites = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    items = await ApiService.getAllAmiibo();
    favorites = await FavoriteService.getFavorites();
    setState(() => loading = false);
  }

  bool isFavorite(Amiibo item) {
    return favorites.any((e) => e.head == item.head);
  }

  Future<void> toggleFavorite(Amiibo item) async {
    if (isFavorite(item)) {
      await FavoriteService.removeFavorite(item);
    } else {
      await FavoriteService.addFavorite(item);
    }
    favorites = await FavoriteService.getFavorites();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nintendo Amiibo")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(item.image, width: 50, height: 50),
                  ),
                  title: Text(item.name),
                  subtitle: Text("Game Series: ${item.gameSeries} • ${item.type}"),
                  trailing: IconButton(
                    icon: Icon(
                      isFavorite(item)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.red,
                    ),
                    onPressed: () => toggleFavorite(item),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(item: item),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
