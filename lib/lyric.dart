import 'package:flutter/material.dart';
import 'package:nadakata/model/all_data.dart';

class LyricsPage extends StatelessWidget {
  final Song song;
  final Albums album;

  const LyricsPage({
    Key? key,
    required this.song,
    required this.album,
    required String albumCover,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Stack(
            children: [
              // Background gambar
              Image.asset(
                album.albumCover,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),

              // Overlay hitam 60%
              Container(
                width: double.infinity,
                height: 250,
                color: Colors.black.withOpacity(0.6),
              ),

              // Tombol back di kiri atas
              Positioned(
                top: 40,
                left: 16,
                child: CircleAvatar(
                  backgroundColor: Colors.black.withOpacity(0.5),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              // Foto album kecil + teks di kiri bawah
              Positioned(
                bottom: 16,
                left: 16,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        album.albumCover,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          album.artist,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          song.songTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Tombol favorite (stateful)
              const Positioned(bottom: 24, right: 24, child: FavoriteButton()),
            ],
          ),

          // Lirik lagu
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Text(
                song.songLyric,
                textAlign: TextAlign.left,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FavoriteButton extends StatefulWidget {
  const FavoriteButton({Key? key}) : super(key: key);

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 26,
      backgroundColor: Colors.white,
      child: IconButton(
        iconSize: 28,
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          color: Color(0xffEC7FA9),
        ),
        onPressed: () {
          setState(() {
            isFavorite = !isFavorite;
          });
        },
      ),
    );
  }
}
