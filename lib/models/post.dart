// Post-klassen indeholder de oplysninger,
// som skal sendes fra Flutter til vores API.
class Post {

 
  // API'et bruger også denne som reservedelens navn.
  final String title;
  
  // Dart bruger double, mens vores C# API bruger decimal.
  final double price;
  
  final int state;
  
  final String vin;
  
  final String brand;

  final String model;
  
  final int year;


  // Constructor til Post-klassen.
  // required betyder, at alle oplysninger skal medsendes,
  // når vi opretter en instans af Post.
  const Post({
    required this.title,
    required this.price,
    required this.state,
    required this.vin,
    required this.brand,
    required this.model,
    required this.year,
  });


  // toJson() omdanner vores Post-objekt til et Map,
  // som efterfølgende kan konverteres til JSON.
  Map<String, dynamic> toJson() {

    return {
      "_VinNumber": vin,
      "_Name": title,
      "_Price": price,
      "_ProductState": state,
      "_Brand": brand,
      "_Model": model,
      "_Year": year,
    };
  }
}