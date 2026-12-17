
class Smartphone {
  String brand = '';
  String model = '';
  int memoryGb = 0;
  bool isOn = false;
}

void main() {
  Smartphone phone1 = Smartphone();
  phone1.brand = 'Motorola';
  phone1.model = '42';
  phone1.memoryGb = 32;
  phone1.isOn = true;

  Smartphone phone2 = Smartphone();
  phone2.brand = 'Appliphone';
  phone2.model = 'proxmaxmin 67';
  phone2.memoryGb = 300000;
  phone2.isOn = false;

  print('${phone1.brand} ${phone1.model}, '
      '${phone1.memoryGb} GB, включён: ${phone1.isOn}');

  print('${phone2.brand} ${phone2.model}, '
      '${phone2.memoryGb} GB, включён: ${phone2.isOn}');
}
