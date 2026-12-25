import 'package:material_ui/material_ui.dart';
import 'package:multy_todo/global/hive_box.dart';

class BoxWidget extends StatelessWidget {
  const new(
    this.headlinerdata,
    this.textdata,
    this.indx,
    this.child, {
    super.key,
  });

  final String headlinerdata;
  final String textdata;
  final int indx;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 2),
        borderRadius: BorderRadius.circular(4),
      ),
      padding: .all(15),
      child: Row(
        spacing: 10,
        mainAxisAlignment: .spaceBetween,
        children: [
          Column(
            spacing: 10,
            children: [
              //Examlple data
              Text(headlinerdata),
              SizedBox(
                width: 255,
                //Examlple data
                child: Text(textdata),
              ),
            ],
          ),
          child,
        ],
      ),
    );
  }
}
