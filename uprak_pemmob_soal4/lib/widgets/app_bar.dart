import 'package:flutter/material.dart';
import '../app_state.dart';
import '../constants.dart';

/// AppBar dengan format '[Judul] - [NIM]' + tombol Light/Dark Mode
PreferredSizeWidget buildAppBar(String title, {bool automaticallyImplyLeading = true}) {
  return AppBar(
    automaticallyImplyLeading: automaticallyImplyLeading,
    title: Text('$title - $kNim'),
    actions: [
      ListenableBuilder(
        listenable: appState,
        builder: (context, _) => IconButton(
          tooltip: appState.isDark ? 'Mode Terang' : 'Mode Gelap',
          icon: Icon(appState.isDark ? Icons.light_mode : Icons.dark_mode),
          onPressed: appState.toggleTheme,
        ),
      ),
    ],
  );
}
