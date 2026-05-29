import 'package:labbaik/features/home/domain/entities/service.dart';

class ServiceModel {
  final bool? success;
  final String? message;
  final List<ServiceResponseModel>? data;

  ServiceModel({this.success, this.message, this.data});

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
    success: json['success'] as bool?,
    message: json['message'] as String?,
    data: json['data'] == null
        ? []
        : List<ServiceResponseModel>.from(
            json['data']!
                .map(
                  (x) =>
                      ServiceResponseModel.fromJson(x as Map<String, dynamic>),
                )
                .where((service) => _isValidService(service))
                .toList(),
          ),
  );

  static bool _isValidService(ServiceResponseModel service) {
    return service.id != null &&
        service.id!.trim().isNotEmpty &&
        service.serviceName != null &&
        service.serviceName!.trim().isNotEmpty &&
        service.displayOrder != null;
  }
}

class ServiceResponseModel {
  final String? id;
  final String? serviceName;
  final String? serviceDescription;
  final String? serviceImage;
  final String? serviceOfferProvider;
  final String? serviceDeliveryTime;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final String? slug;
  final String? serviceType;
  final int? displayOrder;
  final String? tabLabel;
  final List<SubServiceModel>? subService;

  ServiceResponseModel({
    this.id,
    this.serviceName,
    this.serviceDescription,
    this.serviceImage,
    this.serviceOfferProvider,
    this.serviceDeliveryTime,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.slug,
    this.serviceType,
    this.displayOrder,
    this.tabLabel,
    this.subService,
  });

  factory ServiceResponseModel.fromJson(Map<String, dynamic> json) =>
      ServiceResponseModel(
        id: json['_id'] as String?,
        serviceName: json['service_name'] as String?,
        serviceDescription: json['service_description'] as String?,
        serviceImage: json['service_image'] as String?,
        serviceOfferProvider: json['service_offerProvider'] as String?,
        serviceDeliveryTime: json['service_deliveryTime'] as String?,
        isActive: json['is_active'] as bool?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] == null
            ? null
            : DateTime.parse(json['updated_at'] as String),
        v: json['__v'] as int?,
        slug: json['slug'] as String?,
        serviceType: json['service_type'] as String?,
        displayOrder: json['display_order'] as int?,
        tabLabel: json['tab_label'] as String?,
        subService: json['sub_service'] == null
            ? []
            : List<SubServiceModel>.from(
                json['sub_service']!.map(
                  (x) => SubServiceModel.fromJson(x as Map<String, dynamic>),
                ),
              ),
      );

  Service? toEntity() {
    _requireField(id, 'id');
    _requireField(serviceName, 'service_name');
    _requireField(displayOrder, 'display_order');

    return Service(
      id: id!.trim(),
      serviceName: serviceName!.trim(),
      serviceDescription: _optional(serviceDescription),
      serviceImage: _optional(serviceImage),
      serviceOfferProvider: _optional(serviceOfferProvider),
      serviceDeliveryTime: _optional(serviceDeliveryTime),
      isActive: isActive,
      slug: _optional(slug),
      serviceType: _optional(serviceType),
      displayOrder: displayOrder!,
      tabLabel: _optional(tabLabel),
      subServices: subService?.map((x) => x.toEntity()).toList(),
    );
  }

  static void _requireField(dynamic value, String field) {
    if (value == null || (value is String && value.trim().isEmpty)) {
      throw Exception('Missing required service field: $field');
    }
  }

  static String? _optional(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return value.trim();
  }
}

class SubServiceModel {
  final String? id;
  final String? serviceId;
  final String? subserviceName;
  final String? subserviceImage;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  SubServiceModel({
    this.id,
    this.serviceId,
    this.subserviceName,
    this.subserviceImage,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SubServiceModel.fromJson(Map<String, dynamic> json) =>
      SubServiceModel(
        id: json['_id'] as String?,
        serviceId: json['service_id'] as String?,
        subserviceName: json['subservice_name'] as String?,
        subserviceImage: json['subservice_image'] as String?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] == null
            ? null
            : DateTime.parse(json['updated_at'] as String),
        v: json['__v'] as int?,
      );

  SubService toEntity() {
    return SubService(
      id: id,
      serviceId: _optional(serviceId),
      subserviceName: _optional(subserviceName),
      subserviceImage: _optional(subserviceImage),
    );
  }

  static String? _optional(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return value.trim();
  }
}
