class PackageDetails {
  final String title;
  final String destination;
  final String duration;
  final int price;

  PackageDetails({
    required this.title,
    required this.destination,
    required this.duration,
    required this.price,
  });

  factory PackageDetails.fromJson(Map<String, dynamic> json) {
    return PackageDetails(
      title: json["title"] ?? "",
      destination: json["destination"] ?? "",
      duration: json["duration"] ?? "",
      price: json["price"] ?? 0,
    );
  }
}