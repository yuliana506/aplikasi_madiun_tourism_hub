
class MarkerModel {
  final int id;
  final String name;
  final String? description;
  final double latitude;
  final double longitude;
  final String? category;
  final String? image;

  MarkerModel({
    required this.id,
    required this.name,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.category,
    required this.image,
  });
  factory MarkerModel.fromJson(Map<String, dynamic> json){
    return MarkerModel(
      id: json['id'], 
      name: json['name'], 
      description: json['description'], 
      latitude: double.parse(json['latitude'].toString()), 
      longitude: double.parse(json['longitude'].toString()), 
      category: json['category'], 
      image: json['image']);
  }
}

