import 'package:material_ui/material_ui.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sql/db/sql.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Database db = await openAppDatabase();
  runApp(MainApp(db: db));
}

class MainApp extends StatefulWidget {
  Database db;
  MainApp({super.key, required this.db});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  Future<List<Map<String, dynamic>>> getCheeseRows() async {
    await addCheeses(widget.db);
    return await getCheeses(widget.db) as List<Map<String, dynamic>>;
  }

  late Future<List<Map>?> cheese;

  @override
  void initState() {
    super.initState();
    cheese = getCheeseRows();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Center(
              child: FutureBuilder(
                future: cheese,
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.hasData) {
                    return Column(
                      mainAxisAlignment: .center,
                      crossAxisAlignment: .center,
                      spacing: 12,
                      children: [
                        Text('${asyncSnapshot.data!.length.toString()} rows returned'),
                        Text(asyncSnapshot.data![0]['name']),
                        Text(asyncSnapshot.data![1]['name']),
                      ],
                    );
                  } else {
                    return Text('No DB yet');
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
