import 'package:material_ui/material_ui.dart';
import 'package:multy_todo/res/database/todohive.dart';

import '../../global/hive_box.dart';

class ValToDoclassadd(
  TextEditingController contrhead,
  TextEditingController contrtext,
) {
  final valheadl = contrhead.text.trim();
  final valtext = contrtext.text.trim();
  void getval(BuildContext context) {
    switch (valheadl == '') {
      case true:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Внимание! Заголовок обязательное поле')),
        );
      case false:
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Данные успешно записаны!')));
        _hiveadd();
        debugPrint(valheadl);
        debugPrint(valtext);
    }
  }

  void _hiveadd() async {
    await hiveBox.add(Todohive(headliner: valheadl, textins: valtext));
  }
}
