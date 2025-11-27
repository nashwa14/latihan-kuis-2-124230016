import 'package:flutter/material.dart';
import '../models/amiibo.dart';
import '../services/favorite_service.dart';

class DetailScreen extends StatefulWidget {
  final Amiibo item;

  const DetailScreen({super.key, required this.item});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  List<Amiibo> favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  loadFavorites() async {
    favorites = await FavoriteService.getFavorites();
    setState(() {});
  }

  bool isFavorite() {
    return favorites.any((e) => e.head == widget.item.head);
  }

  toggleFavorite() async {
    if (isFavorite()) {
      await FavoriteService.removeFavorite(widget.item);
    } else {
      await FavoriteService.addFavorite(widget.item);
    }
    await loadFavorites();
  }

  Widget buildRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, color: Colors.grey)),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final release = item.release ?? {};

    return Scaffold(
      appBar: AppBar(
        title: const Text("Amiibo Details"),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite() ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: toggleFavorite,
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Gambar + Nama
            Center(
              child: Column(
                children: [
                  Image.network(item.image, height: 180),
                  const SizedBox(height: 12),
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// Info
            buildRow("Amiibo Series", item.gameSeries),
            buildRow("Character", item.name),
            buildRow("Game Series", item.gameSeries),
            buildRow("Type", item.type),
            buildRow("Head", item.head),
            buildRow("Tail", item.tail),

            const SizedBox(height: 18),

            /// Release Dates Section
            const Text(
              "Release Dates",
              style: TextStyle(
                fontSize: 18,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            buildRow("Australia", release["au"] ?? "-"),
            buildRow("Europe", release["eu"] ?? "-"),
            buildRow("Japan", release["jp"] ?? "-"),
            buildRow("North America", release["na"] ?? "-"),
          ],
        ),
      ),
    );
  }
}
