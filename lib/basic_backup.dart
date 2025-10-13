void main() {
  var x = 42;
  int y = 7; // double, String,
  final now = DateTime.now();
  const pi = 3.14;
  dynamic something = 'Hello';
  // something.toSomethingOther();
  Object? maybeSomething;
  final result = maybeSomething?.hashCode ?? 12323;
  // maybeSomething.toSomethingOther();

  if (y > 6) {
    print(something.length);
  } else if (y < 6) {
    print(something.hashCode);
  } else {
    print(something);
  }

  for (var i = 0; i < 10; i++) {
    print(i);
  }

  for (final e in [1, 2, 345]) {}

  switch ("Text") {
    case "Text":
      print("It's Text");
    case "Other":
      print("It's Other");
      break;
    default:
      print("It's something else");
  }

  final result1 = switch ("Text") {
    "Text" => 1,
    "Other" => 2,
    _ => 3,
  };

  greet("World", prefix: "Hi");
  greet1("World", "Hi");
}

int add(int a, int b) => a + b;

String greet(String name, {String prefix = "Hello"}) => '$prefix, $name!';

String greet1(String name, [String prefix = "Hello"]) => '$prefix, $name!';

Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return "Fetched Data";
}

Stream<int> tick() async* {
  for (int i = 0; i < 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}