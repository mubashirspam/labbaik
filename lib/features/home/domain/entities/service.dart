class Service {
  final String id;
  final String serviceName;
  final String? serviceDescription;
  final String? serviceImage;
  final String? serviceOfferProvider;
  final String? serviceDeliveryTime;
  final bool? isActive;
  final String? slug;
  final String? serviceType;
  final int displayOrder;
  final String? tabLabel;
  final List<SubService>? subServices;

  Service({
    required this.id,
    required this.serviceName,
    this.serviceDescription,
    this.serviceImage,
    this.serviceOfferProvider,
    this.serviceDeliveryTime,
    this.isActive,
    this.slug,
    this.serviceType,
    required this.displayOrder,
    this.tabLabel,
    this.subServices,
  });
}

class SubService {
  final String? id;
  final String? serviceId;
  final String? subserviceName;
  final String? subserviceImage;

  SubService({
    this.id,
    this.serviceId,
    this.subserviceName,
    this.subserviceImage,
  });
}
