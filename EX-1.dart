enum Skill { FLUTTER, DART, OTHER }

class Address{
  String street;
  String city;
  int zipCode;

  Address(this.street, this.city, this.zipCode);
}

class Employee {
  String _name;
  static const _baseSalary = 40000;
  List<Skill> _skill;
  Address _address;
  int _experience;


  Employee(this._name, this._skill, this._address, this._experience);
  Employee.mobileDeveloper(this._name, this._address, this._experience) : _skill = [Skill.FLUTTER, Skill.DART];

  String get name => this._name;
  int get baseSalary => Employee._baseSalary;
  List<Skill> get skill => this._skill;
  Address get address => this._address;
  int get experience => this._experience;


  int salary(){
    int salary = baseSalary;
    for(int i = 0; i< experience; i++){
      salary += 2000;
    }
    for(Skill s in skill){
      switch(s){
        case Skill.FLUTTER:
          salary += 5000;
        break;
        case Skill.DART:
          salary += 3000;
        break;
        case Skill.OTHER:
          salary += 1000;
        break;
      }
    }

    return salary;
  }

  void printDetails() {
    print('Employee: $name, Base Salary: \$${baseSalary}, Salary: \$${salary()}');
    print('Address: street: ${address.street}, city: ${address.city}, zip code: ${address.zipCode}');
    print('Experience: ${experience} year');
  }

}

void main() {
 var emp1 = Employee(
    "Alice",
    [Skill.FLUTTER, Skill.OTHER],
    Address("123 Street", "Phnom Penh", 12000),
    3, 
  ); 
  emp1.printDetails();

}