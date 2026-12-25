import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:multy_todo/global/hive_box.dart';

import '../widgets/all_widgets.dart';

class MainScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

//TODO логика на полученеи данных из дб
class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Wrap(
            spacing: 50,
            runSpacing: 20,
            children: [
              Container(
                margin: .only(right: 20, left: 20, top: 50),
                padding: .only(bottom: 10, top: 5),
                width: 400,
                decoration: BoxDecoration(
                  shape: .rectangle,
                  border: .all(width: 4),
                  borderRadius: .circular(20),
                ),
                child: Column(
                  children: [
                    Text('Твой лист задач'),
                    Divider(thickness: 4, color: Colors.black),
                    SizedBox(
                      width: 390,
                      height: 500,
                      //TODO логика вставление данных из дб
                      child: ListView.builder(
                        itemCount: hiveBox.length,
                        itemBuilder: (context, index) {
                          return Card(
                            child: BoxWidget(
                              hiveBox.getAt(index).headliner.toString(),
                              hiveBox.getAt(index).textins.toString(),
                              index,
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    hiveBox.deleteAt(index);
                                  });
                                },
                                icon: Icon(
                                  Icons.delete_forever,
                                  size: 30,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Divider(thickness: 4, color: Colors.black),
                    FloatingActionButton(
                      onPressed: () => context.goNamed('addlist'),
                      child: Icon(Icons.add),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
