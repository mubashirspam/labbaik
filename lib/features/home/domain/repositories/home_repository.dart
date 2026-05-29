import 'package:labbaik/core/core.dart';
import '../entities/entities.dart';

abstract class HomeRepository {
  Future<ApiResponse<List<Service>>> getAllServices();
}
