class Product{
  String id;
  String code;
  String description;
  String type;
  String status;

  Product({
    required this.id,
    required this.code,
    required this.description,
    required this.type,
    required this.status,

  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      code: json['code']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'id': id,
      'code': code,
      'description': description,
      'type': type,
      'status': status,
    };
    return data;
  }
}