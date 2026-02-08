import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:json_riverpod_practise/album_provider.dart';
class Homapge extends ConsumerWidget {
  const Homapge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final albumAsync = ref.watch(albumProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Homepage'),
      ),
      body: Center(
        child: albumAsync.when(
          data: (albums) {
            return ListView.builder(
              itemCount: albums.length,
              itemBuilder: (context, index) {
                final album = albums[index];
                return ListTile(
                  title: Text(album.title),
                );
              },
            );
          },
          loading: () => const CircularProgressIndicator(),
          error: (error, stack) => Text(error.toString()),
        ),
      ),
    );
  }
}
