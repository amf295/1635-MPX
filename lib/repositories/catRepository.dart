import '../models/catModel.dart';
import '../services/catApiService.dart';

abstract class CatRepository {
  Future<List<CatModel>> getBreeds();
}

class CatApiRepository implements CatRepository {
  final CatApiService _api;
  CatApiRepository(this._api);
 
  @override
  Future<List<CatModel>> getBreeds() => _api.getBreeds();
}