import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:labbaik/core/network/api_response.dart';
import 'package:labbaik/core/network/status.dart';
import '../../domain/entities/entities.dart';
import '../../data/repositories/repositories.dart';

class ServicesState {
  final ApiResponse<List<Service>> servicesResponse;

  ServicesState({ApiResponse<List<Service>>? servicesResponse})
    : servicesResponse = servicesResponse ?? ApiResponse.initial();

  ServicesState copyWith({ApiResponse<List<Service>>? servicesResponse}) {
    return ServicesState(
      servicesResponse: servicesResponse ?? this.servicesResponse,
    );
  }

  bool get isLoading => servicesResponse.status == Status.loading;
  bool get isError => servicesResponse.status == Status.error;
  bool get isCompleted => servicesResponse.status == Status.completed;
  bool get isEmpty => isCompleted && (servicesResponse.data?.isEmpty ?? true);

  List<Service> get allServices {
    final serviceList = servicesResponse.data ?? [];
    serviceList.sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
    return serviceList;
  }

  List<Service> get services => allServices.take(7).toList();

  String? get errorMessage => servicesResponse.error?.message;
}

class ServicesNotifier extends Notifier<ServicesState> {
  @override
  ServicesState build() {
    final initialState = ServicesState();
    Future.microtask(() => fetchServices());
    return initialState;
  }

  Future<void> fetchServices() async {
    state = state.copyWith(servicesResponse: ApiResponse.loading());

    final response = await ref.read(homeRepositoryProvider).getAllServices();

    state = state.copyWith(servicesResponse: response);
  }

  Future<void> refresh() async {
    await fetchServices();
  }
}

final servicesProvider = NotifierProvider<ServicesNotifier, ServicesState>(
  ServicesNotifier.new,
);
