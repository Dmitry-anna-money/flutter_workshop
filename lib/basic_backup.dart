void main() async {
  var x = 42;
  int y = x;
  final now = DateTime.now();
  const pi = 3.14;
  dynamic something = 'Hello, Dart!';
  Object maybeSomething = 123;
  Object? nullable;

  something.some();
  // maybeSomething.some();
  final result = nullable?.toString() ?? 123213212;
  nullable!.toString();

  if (y > 5) {
    // print(nullable.length);
  } else if (y < 5) {
    // print(nullable.isEmpty);
  } else {
    print(nullable.hashCode);
  }

  for (var i = 0; i < 10; i++) {
    print(i);
  }

  for (final e in [1, 2, 3]) {
    print(e);
  }

  switch ("String") {
    case "one":
      print("one");
    // break;
    case "two":
      print("two");
      break;
    default:
      print("default");
  }

  final switchResult = switch ("String") {
    "one" => 1,
    "two" => 2,
    _ => 0,
  };

  final data = await fetchData();
  print(data);
}

Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 1));
  return "Data fetched";
}

Stream<int> tick() async* {
  for (int i = 0; i < 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}

class Animal {
  void makeSound() {
    print("Some generic animal sound");
  }
}

class Cat extends Animal {
  @override
  void makeSound() {
    print("Meow");
  }
}

abstract class Repository {
  Future<void> save(String data);
}

abstract class BaseRepository {}

interface class Service {
  void performAction() {
    print("Action performed");
  }
}

class RepositoryImpl {
  Future<void> save(String data) {
    // TODO: implement save
    throw UnimplementedError();
  }
}

class MockRepositoryImpl implements RepositoryImpl {
  @override
  Future<void> save(String data) {
    // TODO: implement save
    throw UnimplementedError();
  }
}
