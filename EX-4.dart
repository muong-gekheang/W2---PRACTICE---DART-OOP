enum ReceiveMethod{pickUp, delivery}

class Product{
  static List<Product> _products = [];
  String _name; 
  double _price;
  int _quantity;

  Product({required String name, required double price, required int quantity}): this._name = name, this._price = price, this._quantity = quantity;
  
  static List<Product> get products => _products;
  String get name => this._name;
  double get price => this._price;
  int get quantity => this._quantity;

  void addProduct(){
    _products.add(this);
  }
  
  @override
  String toString() {
    return 'Product name: $_name, Price: $_price, Stock: $_quantity';
  }
}

class OrderProduct{
  Product _product;
  int _amount;

  Product get product => this._product;
  int get amount => this._amount;

  OrderProduct({required Product product, required int amount}): this._product = product, this._amount = amount {
    if(amount < 1){
      throw Exception('quantity must be at least 1');
    }
    if(amount > product._quantity){
      throw Exception('The product stock is not enough, There is only ${product._quantity} ${product._name} left');
    }
    product._quantity -= amount;
  }
}

class Address{
  String _street;
  String _city;
  int _zipCode;

  String get street => this._street;
  String get city => this._city;
  int get zipCode => this._zipCode;

  Address({required String street, required String city, required int zipCode}): this._street = street, this._city = city, this._zipCode = zipCode;
}

class Order{
  List<OrderProduct> _orderedProducts = [];
  ReceiveMethod _receiveMethod;
  String _phoneNumber;
  double _totalPrice = 0;
  Address? _address;

  List<OrderProduct> get product => this._orderedProducts;
  ReceiveMethod get receiveMethod => this._receiveMethod;
  String get phoneNumber => this._phoneNumber;
  double get totalPrice => this._totalPrice;
  Address? get address => this._address;


  Order({required List<OrderProduct> orderedProducts, required ReceiveMethod receiveMethod, required String phoneNumber, Address? address}):  this._orderedProducts = orderedProducts, this._receiveMethod = receiveMethod, this._phoneNumber = phoneNumber, this._address = address{
    if(_receiveMethod == ReceiveMethod.delivery && _address == null){
      throw Exception('The address must not be null if the receiveMethod is delivery');
    };
    if(_receiveMethod == ReceiveMethod.pickUp && _address != null){
      throw Exception('The address must be null if the receiveMethod is pick up');
    }
    calculateTotalAmount(orderedProducts);
  }

  double calculateTotalAmount(List<OrderProduct> _orderedProduct){
    for(OrderProduct order in _orderedProduct){
      _totalPrice += order._amount * order._product._price;
    }
    return _totalPrice;
  }

  @override
  String toString() {
    StringBuffer receipt = StringBuffer();

    receipt.writeln("========== ORDER RECEIPT ==========");
    receipt.writeln("Phone Number: ${_phoneNumber}");
    receipt.writeln("Receive Method: ${_receiveMethod.name}");

    if (_address != null) {
      receipt.writeln("Address: ${_address!._street}, ${_address!._city}, ${_address!._zipCode}");
    }

    receipt.writeln("\nItems:");
    receipt.writeln("-----------------------------------");

    for (OrderProduct op in _orderedProducts) {
      double subtotal = op._amount * op._product._price;
      receipt.writeln(
          "${op._product.name} (x${op._amount})  →  \$${subtotal.toStringAsFixed(2)}");
    }

    receipt.writeln("-----------------------------------");
    receipt.writeln("TOTAL: \$${_totalPrice.toStringAsFixed(2)}");
    receipt.writeln("===================================");

    return receipt.toString();
  }

}


void main(){
  Product apple = Product(name: 'Apple', price: 1.5, quantity: 10);
  Product banana = Product(name: 'Banana', price: 0.8, quantity: 20);
  Product orange = Product(name: 'Orange', price: 2.0, quantity: 15);
  apple.addProduct();
  banana.addProduct();
  orange.addProduct();

  print('\nAll products:');
  for (var p in Product.products) {
    print(p);
  }

  OrderProduct item1 = OrderProduct(product: apple, amount: 2);
  OrderProduct item2 = OrderProduct(product: banana, amount: 2);

  List<OrderProduct> orderedProducts1 = [item1, item2];
  
  Order order1 = Order(orderedProducts: orderedProducts1, receiveMethod: ReceiveMethod.pickUp, phoneNumber: '010848222');

  print('\n Stock update after an order:');
  for (var p in Product.products) {
    print(p);
  }
  print(order1);

  OrderProduct item3 = OrderProduct(product: orange, amount: 2);
  OrderProduct item4 = OrderProduct(product: banana, amount: 5);
  OrderProduct item5 = OrderProduct(product: apple, amount: 1);

  List<OrderProduct> orderedProducts2 = [item3, item4, item5];
  Address address2 = Address(street: '310', city: 'Phnom Penh', zipCode: 102300);
  Order order2 = Order(orderedProducts:orderedProducts2, receiveMethod: ReceiveMethod.delivery, phoneNumber: '010848222', address: address2);

  print(order2);
  
}


