class ProductModel {
  final int id;
  final String name;
  final double price;
  final String image;
  final String description;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });
}

class ProductsModel {
  final List<ProductModel> listOfProducts;

  ProductsModel({required this.listOfProducts});
  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    final listProducts = json["data"]
        .map<ProductModel>(
          (product) => ProductModel(
            id: product["id"],
            name: product["name"],
            price: product["price"],
            image: product["image"],
            description: product["description"],
          ),
        )
        .toList();
    return ProductsModel(listOfProducts: listProducts);
  }
}
