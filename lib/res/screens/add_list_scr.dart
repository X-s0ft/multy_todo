import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:multy_todo/res/classes/val_add_class.dart';

class AddListScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AddListScreen> createState() => _AddListScreenState();
}

class _AddListScreenState extends State<AddListScreen> {
  final _controllerheadliner = TextEditingController();
  final _controllertext = TextEditingController();

  @override
  void dispose() {
    _controllerheadliner.dispose();
    _controllertext.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 30,
          children: [
            Text('Добавить задание'),
            Row(
              mainAxisAlignment: .center,
              spacing: 20,
              children: [
                Text('Заголовок:'),
                SizedBox(
                  width: 290,
                  child: TextField(
                    maxLength: 30,
                    controller: _controllerheadliner,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: .center,
              spacing: 20,
              children: [
                Text('Задание:'),
                SizedBox(
                  width: 310,
                  child: TextField(
                    controller: _controllertext,
                    maxLines: 10,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 40, color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            FloatingActionButton(
              onPressed: () {
                ValToDoclassadd(
                  _controllerheadliner,
                  _controllertext,
                ).getval(context);
              },
              child: Icon(Icons.save),
            ),
            TextButton(
              onPressed: () => context.goNamed('mainscreen'),
              child: Text('Назад'),
            ),
          ],
        ),
      ),
    );
  }
}
