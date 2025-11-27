import 'package:flutter/material.dart';
import '../models/amiibo.dart';
import '../services/favorite_service.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<Amiibo> favorites = [];

  @override
  void initState() {
    super.initState();
    loadFav();
  }

  Future<void> loadFav() async {
    favorites = await FavoriteService.getFavorites();
    setState(() {});
  }

  Future<void> removeItem(Amiibo item) async {
    await FavoriteService.removeFavorite(item);
    await loadFav();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${item.name} dihapus dari favorite")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite")),
      body: favorites.isEmpty
          ? const Center(child: Text("Belum ada favorite"))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, i) {
                final item = favorites[i];
                return Dismissible(
                  key: Key(item.head),
                  direction: DismissDirection.endToStart,
                  background: Container(color: Colors.red),
                  onDismissed: (_) => removeItem(item),
                  child: ListTile(
                    leading: Image.network(item.image),
                    title: Text(item.name),
                    subtitle: Text(item.gameSeries),
                  ),
                );
              },
            ),
    );
  }
}
