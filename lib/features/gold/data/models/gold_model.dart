class GoldModel {
  GoldModel({
    required this.name,
    required this.price,
    required this.symbol,
    required this.updatedAt,
    required this.updatedAtReadable,
  });

  final String name;
  final double price;
  final String symbol;
  final String updatedAt;
  final String updatedAtReadable;

  factory GoldModel.fromJson(Map<String, dynamic> json) {
    return GoldModel(
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      symbol: json['symbol'] as String,
      updatedAt: json['updatedAt'] as String,
      updatedAtReadable: json['updatedAtReadable'] as String,
    );
  }
}
