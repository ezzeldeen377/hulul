import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hulul/core/constants/app_icons.dart';

class ServicesResponse {
  final bool success;
  final String message;
  final List<ServiceModel> data;

  ServicesResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ServicesResponse.fromJson(Map<String, dynamic> json) =>
      ServicesResponse(
        success: json["success"] ?? false,
        message: json["message"] ?? "",
        data: json["data"] == null
            ? []
            : List<ServiceModel>.from(
                json["data"].map((x) => ServiceModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class ServiceModel {
  final int id;
  final int? parentId;
  final String nameAr;
  final String? nameEn;
  final String? descriptionAr;
  final String? descriptionEn;
  final String? image;
  final String? icon;
  final bool? isActive;
  final bool isFeatured;
  final List<ServiceModel> children;

  ServiceModel({
    required this.id,
    this.parentId,
    required this.nameAr,
    this.nameEn,
    this.descriptionAr,
    this.descriptionEn,
    this.image,
    this.icon,
    this.isActive,
    required this.isFeatured,
    required this.children,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
        id: json["id"] ?? 0,
        parentId: json["parent_id"] ?? json["category_id"],
        nameAr: json["name_ar"] ?? "",
        nameEn: json["name_en"] ?? "",
        descriptionAr: json["description_ar"],
        descriptionEn: json["description_en"],
        image: json["image"],
        icon: json["icon"],
        isActive: json["is_active"],
        isFeatured: json["is_featured"] ?? false,
        children: json["children"] == null
            ? []
            : List<ServiceModel>.from(
                json["children"].map((x) => ServiceModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "parent_id": parentId,
        "name_ar": nameAr,
        "name_en": nameEn,
        "description_ar": descriptionAr,
        "description_en": descriptionEn,
        "image": image,
        "icon": icon,
        "is_active": isActive,
        "is_featured": isFeatured,
        "children": List<dynamic>.from(children.map((x) => x.toJson())),
      };
}

extension ServiceModelExtension on ServiceModel {
  Color get color {
    const serviceColors = [
      Color(0xFFFFEEDB), // Soft Peach Orange
      Color(0xFFFFF7CD), // Lemon Cream Light
      Color(0xFFFDEBD0), // Soft Apricot
      Color(0xFFFEF5E7), // Creamy Butter
      Color(0xFFFDF3E1), // Light Amber Blush
      Color(0xFFFAD7A1), // Soft Mustard Gold
      Color(0xFFFFE4C4), // Bisque Warm
      Color(0xFFFFF5EE), // Seashell Warm
    ];
    return serviceColors[id % serviceColors.length];
  }

  String get defaultIconAsset {
    switch (id) {
      case 1: // Cleaning
        return AppIcons.ac;
      case 2: // Maintenance
        return AppIcons.plumbing;
      case 3: // Painting
        return AppIcons.electricsty;
      case 4: // Plumbing
        return AppIcons.waterPumb;
      case 5: // Electrical
        return AppIcons.insects;
      case 6: // Carpentry
        return AppIcons.paint;
      case 7: // HVAC
        return AppIcons.clean;
      case 8: // HVAC
        return AppIcons.cleanWaterStock;
      case 9: // HVAC
        return AppIcons.cleanFront;
      case 10: // HVAC
        return AppIcons.cleanFloor;
      case 11: // HVAC
        return AppIcons.cleanAc;
      case 12: // HVAC
        return AppIcons.fillFaroun;
      case 13: // HVAC
        return AppIcons.more;
      default:
        return AppIcons.more;
    }
  }
}
