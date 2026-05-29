import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:labbaik/features/home/domain/entities/entities.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_error.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_ds.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource _remoteDataSource;

  HomeRepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResponse<List<Service>>> getAllServices() async {
    try {
      final response = await _remoteDataSource.getAllServices();

      if (response.data == null || response.data!.isEmpty) {
        return ApiResponse.completed([]);
      }

      final services = response.data!
          .map((model) {
            try {
              return model.toEntity();
            } catch (e) {
              return null;
            }
          })
          .whereType<Service>()
          .toList();

      return ApiResponse.completed(services);
    } on ServerException catch (e) {
      return ApiResponse.error(
        ApiError.server(e.message, statusCode: e.statusCode),
      );
    } on NetworkException catch (e) {
      return ApiResponse.error(ApiError.network(e.message));
    } on UnauthorizedException catch (e) {
      return ApiResponse.error(ApiError.unauthorized(e.message));
    } catch (e) {
      return ApiResponse.error(ApiError.server(e.toString()));
    }
  }
}

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  final remoteDataSource = ref.watch(homeRemoteDataSourceProvider);
  return HomeRepositoryImpl(remoteDataSource);
});
