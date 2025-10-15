enum Gender{female, male}
class BankAccount {
  // TODO
  final int _accountId;
  String _name;
  double _balance;
  bool _isActive;

  BankAccount(this._accountId, this._name): _balance = 0, _isActive = true;

  // getter
  int get accountId => this._accountId;
  String get name => this._name;
  double get balance => this._balance;
  bool get isActive => this._isActive;



  // method
  void withdraw(double amount){
    if(amount > balance){
      throw Exception('The account balance is: ${balance}. You cannot withdraw more than that.');
    }

    else{
      _balance -= amount;
    }
  }

  void credit(double amount){
    _balance += amount;
  }
}

class Bank {
  // TODO
  String _name;
  
  List<BankAccount> _accounts;

  Bank({required String name}):_name = name, _accounts = [];

  BankAccount createAccount(int accountId, String name){
    bool exist = _accounts.any((acc) => acc.accountId == accountId);
    if(exist){
      throw Exception('this ID ${accountId} has already existed');
    }
    BankAccount newAccount = BankAccount(accountId, name);
    _accounts.add(newAccount);
    return newAccount;
  }
    
}

 
void main() {

  Bank myBank = Bank(name: "CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');

  print(ronanAccount.balance); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.balance); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.balance); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Insufficient balance for withdrawal!
  }

  try {
    myBank.createAccount(100, 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Account with ID 100 already exists!
  }




}
