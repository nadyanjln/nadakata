import 'package:flutter/material.dart';
import 'package:nadakata/lyric.dart';
import 'package:nadakata/model/all_data.dart';
import 'package:nadakata/album.dart';

class ArtistPage extends StatelessWidget {
  final Artist artist;

  const ArtistPage({Key? key, required this.artist}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ambil semua album dari artis ini
    final artistAlbums = albumsList
        .where((album) => album.artist == artist.artistName)
        .toList();

    // Ambil album pertama sebagai top album
    final topAlbum = artistAlbums.isNotEmpty
        ? artistAlbums.first
        : albumsList.first;

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Foto artis + tombol back
            Stack(
              children: [
                // Gambar artis
                Image.asset(
                  artist.artistPicture,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),

                // Layer hitam transparan
                Container(
                  width: double.infinity,
                  height: 250,
                  color: Colors.black.withOpacity(0.6),
                ),

                // Tombol back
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

                // Nama artis di tengah
                Positioned.fill(
                  child: Center(
                    child: Text(
                      artist.artistName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Top Album
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: const Text(
                "Top Album",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            AlbumRec(albums: artistAlbums),

            const SizedBox(height: 12),

            // Today's Picks
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Text(
                "Today’s Picks",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 8),
            Songs(album: topAlbum), // FIX: passing Albums, bukan List<Song>
          ],
        ),
      ),
    );
  }
}

class AlbumRec extends StatelessWidget {
  final List<Albums> albums;

  const AlbumRec({Key? key, required this.albums}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: albums.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final album = albums[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AlbumPage(album: album)),
              );
            },
            child: Container(
              width: 120,
              margin: const EdgeInsets.only(right: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      album.albumCover,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    album.albumTitle,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class Songs extends StatelessWidget {
  final Albums album;
  const Songs({Key? key, required this.album}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true, // biar bisa di dalam SingleChildScrollView
      physics:
          const NeverScrollableScrollPhysics(), // biar scrollnya ikut parent
      itemCount: album.songs.length,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemBuilder: (context, index) {
        final song = album.songs[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LyricsPage(
                    song: song,
                    albumCover: album.albumCover,
                    album: album,
                  ),
                ),
              );
            },
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                album.albumCover,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              song.songTitle,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              album.artist,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
            trailing: FavoriteButton(),
          ),
        );
      },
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
    return IconButton(
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: const Color(0xffEC7FA9),
      ),
      onPressed: () {
        setState(() {
          isFavorite = !isFavorite;
        });
      },
    );
  }
}
