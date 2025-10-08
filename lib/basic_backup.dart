const pi = 3.14;

void main() async {
  var x = 42;
  int y = x;
  String a = "Hello, Dart!";
  dynamic xasd = 'asd';
  Object ssdsd = xasd;
  final now = DateTime.now();
  late final nowLazy = DateTime.now();
  nowLazy;

  if (y == 42) {
    print('This is true');
  } else if (y == 43) {
    print('This is false');
  } else {
    print('This is something else');
  }

  for (var i = 0; i < 5; i++) {
    print(i);
  }

  for (final e in [1, 2, 3]) {
    print(e);
  }
  greet("Name", prefix: "Sensei");

  fetchData().then((value) => print(value));

  final result = await fetchData();

  String? name;
  final newName = name ?? "Empty";
  name!.isNotEmpty;
}

int add(int a, int b) => a + b;

String greet(String name, {String prefix = 'Mr./Ms.'}) {
  return 'Hello, $prefix $name!';
}

Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Data loaded';
}

Stream<int> tick() async* {
  for (int i = 0; i < 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}

// TODO add
/// Documentation
Iterable<int> syncGenerator(int n) sync* {
  final animal = Animal.something2();
  for (int i = 0; i < n; i++) {
    yield i; // обычный yield
  }
}

abstract class Something {
  void method();
}

interface class Inter {
  void method() {
    print('object');
  }
}

class Animal {
  final String _name;
  final int age;

  Animal(this._name, this.age);

  Animal.something() : _name = "Unknown", age = 0;

  void sound() {}

  factory Animal.something2() {
    print("asd");
    return Animal("asd", 1);
  }

  void speak() {
    print('$_name makes a sound.');
  }
}

class Dog extends Animal {
  Dog(super.name, super.age);

  @override
  void sound() {
    _name;
  }
}
