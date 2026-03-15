class Phone {
  String number;
  String model;
  double weight;

  Phone() : number = "", model = "", weight = 0;

  Phone.withNumberModel(this.number, this.model) : weight = 0;

  Phone.withAll(this.number, this.model, this.weight);

  void receiveCall(String name) {
    print("Звонит $name");
  }

  String getNumber() {
    return number;
  }

  void sendMessage(List<String> numbers) {
    print("Сообщение будет отправлено на номера:");
    for (int i = 0; i < numbers.length; i++) {
      print(numbers[i]);
    }
  }
}

void main() {
  Phone phone1 = Phone.withAll("89001234567", "Samsung", 180);
  Phone phone2 = Phone.withNumberModel("89117654321", "iPhone");
  Phone phone3 = Phone();

  phone3.number = "89851231212";
  phone3.model = "Xiaomi";
  phone3.weight = 190;

  print("Телефон 1: ${phone1.number} ${phone1.model} ${phone1.weight}");
  print("Телефон 2: ${phone2.number} ${phone2.model} ${phone2.weight}");
  print("Телефон 3: ${phone3.number} ${phone3.model} ${phone3.weight}");

  phone1.receiveCall("Алексей");
  print("Номер: ${phone1.getNumber()}");

  phone2.receiveCall("Мария");
  print("Номер: ${phone2.getNumber()}");

  phone3.receiveCall("Иван");
  print("Номер: ${phone3.getNumber()}");

  phone1.sendMessage(["89000000001", "89000000002", "89000000003"]);
}
