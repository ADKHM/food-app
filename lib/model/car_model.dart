// To parse this JSON data, do
//
//     final carModel = carModelFromJson(jsonString);

import 'dart:convert';

CarModel carModelFromJson(String str) => CarModel.fromJson(json.decode(str));

class CarModel {
    String name;
    int rating;
    String desc;
    int price;
    String image;
    String id;
    String subtitle;

    CarModel({
        required this.name,
        required this.rating,
        required this.desc,
        required this.price,
        required this.image,
        required this.id,
        required this.subtitle
    });

    factory CarModel.fromJson(Map<String, dynamic> json) => CarModel(
        name: json["name"],
        rating: json["rating"],
        desc: json["desc"],
        price: json["price"],
        image: json["image"],
        id: json["id"],
        subtitle: json["subtitle"],
    );

}
