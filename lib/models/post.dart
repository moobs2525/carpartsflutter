// Represents the product data sent from Flutter to the API.
class Post {
  final String title;
  final double price;
  final int state;
  final String vin;
  final String brand;
  final String model;
  final int year;

  // Constructor requiring all product information.
  const Post({
    required this.title,
    required this.price,
    required this.state,
    required this.vin,
    required this.brand,
    required this.model,
    required this.year,
  });

  // Converts the Post object into a map matching the API's expected JSON structure.
  Map<String, dynamic> toJson() {
    return {
      "_VinNumber": vin,
      "_Name": title,
      "_Price": price,
      "_ProductState": state,
      "_Brand": brand,
      "_Model": model,
      "_Year": year
    };
  }
}