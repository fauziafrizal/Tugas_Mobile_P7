class Product {
  final String name;
  final double price;

  Product({
    required this.name,
    required this.price,
  });
}

List<Product> productList = [
  Product(name: "Facial Wash", price: 25000),
  Product(name: "Toner Brightening", price: 30000),
  Product(name: "Serum Vitamin C", price: 45000),
  Product(name: "Moisturizer Hydrating", price: 35000),
  Product(name: "Sunscreen SPF 50", price: 40000),
];
