import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mpx_cat/storage/favoritesStore.dart';
import 'package:mpx_cat/viewModels/favoritesVM.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Starts every test with empty, in-memory storage.
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('toggle adds a cat to favorites, then removes it', () async {
    final vm = FavoritesVM(FavoritesStore());
    await vm.load();

    await vm.toggle('abys');
    expect(vm.isFavorite('abys'), isTrue);

    await vm.toggle('abys');
    expect(vm.isFavorite('abys'), isFalse);
  });

  test('favorites are saved and reloaded by a new ViewModel', () async {
    final first = FavoritesVM(FavoritesStore());
    await first.load();
    await first.toggle('beng');

    // A brand new ViewModel simulates reopening the app.
    final second = FavoritesVM(FavoritesStore());
    await second.load();

    expect(second.loaded, isTrue);
    expect(second.ids, {'beng'});
  });

  test('the favorites set is immutable', () async {
    final vm = FavoritesVM(FavoritesStore());
    await vm.load();
    await vm.toggle('siam');

    expect(() => vm.ids.add('hack'), throwsUnsupportedError);
  });
}