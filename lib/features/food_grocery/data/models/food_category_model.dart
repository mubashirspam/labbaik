import 'package:labbaik/features/food_grocery/domain/entities/food_category.dart';

class FoodCategoryModel {
    bool? success;
    List<Datum>? data;
    int? count;

    FoodCategoryModel({
        this.success,
        this.data,
        this.count,
    });

    factory FoodCategoryModel.fromJson(Map<String, dynamic> json) => FoodCategoryModel(
        success: json["success"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        count: json["count"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "count": count,
    };
}

class Datum {
    String? id;
    String? name;
    String? description;
    String? image;
    String? status;
    String? serviceId;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? v;
    String? createdBy;

    Datum({
        this.id,
        this.name,
        this.description,
        this.image,
        this.status,
        this.serviceId,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.createdBy,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        name: json["name"],
        description: json["description"],
        image: json["image"],
        status: json["status"],
        serviceId: json["serviceId"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        createdBy: json["createdBy"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "description": description,
        "image": image,
        "status": status,
        "serviceId": serviceId,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "createdBy": createdBy,
    };

    FoodCategory? toEntity() {
        if (id == null || id!.trim().isEmpty) return null;
        if (name == null || name!.trim().isEmpty) return null;
        return FoodCategory(
            id: id!.trim(),
            name: name!.trim(),
            description: description?.trim().isEmpty ?? true ? null : description!.trim(),
            image: image?.trim().isEmpty ?? true ? null : image!.trim(),
            status: status?.trim().isEmpty ?? true ? null : status!.trim(),
            serviceId: serviceId?.trim().isEmpty ?? true ? null : serviceId!.trim(),
        );
    }
}
