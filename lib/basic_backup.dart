void main() async {
  var x = 42;
  int y = x;
  final now = DateTime.now();
  const pi = 3.14;
  dynamic something = "Hello";
  something.doSomething();
  Object obj = "World";
  // obj.doSomething();
  Object? nullableObj;
  nullableObj?.toString();
  nullableObj!.toString();
  final result = nullableObj ?? "Default";

  if (x > 0) {
    print('x is positive');
  } else if (x < 0) {
    print('x is negative');
  } else {
    print('x is zero');
  }

  for (var i = 0; i < 5; i++) {
    print(i);
  }

  for (final e in [1, 2, 3]) {
    print(e);
  }

  // final list = [1, 2, 3];
  final list = List.generate(10, (index) => "Item $index");

  greetNamed('Name', prefix: "Dr.");
  greetPositioned('Name', "Dr.");
  greetRequiredNamed(
    name: "Name",
  );

  final data = await fetchData();

  switch ("Number") {
    case "One":
      print("It's One");
      break;
    case "Two":
      print("It's Two");
      break;
    default:
      print("It's something else");
  }

  final res = switch ("Number") {
    "One" => 1,
    "Two" => 2,
    _ => 0,
  };
}

int add(int a, int b) => a + b;

int addDynamic(a, b) => a + b;

String greetNamed(String name, {String prefix = 'Mr./Ms.'}) {
  return 'Hello, $prefix $name!';
}

String greetRequiredNamed({
  required String name,
  String prefix = 'Mr./Ms.',
}) {
  return 'Hello, $prefix $name!';
}

String greetPositioned(String name, [String prefix = 'Mr./Ms.']) {
  return 'Hello, $prefix $name!';
}

Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 1));
  return "Fetched Data";
}

Stream<int> tick() async* {
  for (int i = 0; i < 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}
