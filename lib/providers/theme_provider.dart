import 'package:flutter_mobile_app/providers/auth_provider.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../services/storage_service.dart';

final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return ThemeNotifier(storageService);
});

class ThemeNotifier extends StateNotifier<bool> {
  final StorageService storageService;
  
  ThemeNotifier(this.storageService) : super(false) {
    _loadTheme();
  }
  
  Future<void> _loadTheme() async {
    final isDarkMode = await storageService.getTheme();
    state = isDarkMode;
  }
  
  Future<void> toggleTheme() async {
    state = !state;
    await storageService.saveTheme(state);
  }
}