import 'package:flutter/cupertino.dart';
import 'package:flutter_workshop/practice_1/hello_app.dart';
import 'package:flutter_workshop/practice_2/list_app.dart';
import 'package:flutter_workshop/practice_3/notes_app.dart';
import 'package:flutter_workshop/practice_4/notes_app.dart';
import 'package:flutter_workshop/practice_5/di.dart';
import 'package:flutter_workshop/practice_5/notes_app.dart';
import 'package:flutter_workshop/practice_6/di.dart';
import 'package:flutter_workshop/practice_6/notes_app.dart';
import 'package:flutter_workshop/practice_7/api_app.dart';
import 'package:flutter_workshop/practice_7/di.dart';

// void main() => runApp(HelloApp());
// void main() => runApp(ListApp());
// void main() => runApp(NotesApp());
// void main() => runApp(BlocNotesApp());
// void main() {
//   configureDependencies();
//   runApp(GetItBlocNotesApp());
// }
// void main() {
//   configureCodeGenDependencies();
//   runApp(CodeGenGetItBlocNotesApp());
// }
void main() async {
  configureApiDependencies();
  testApi();
}
