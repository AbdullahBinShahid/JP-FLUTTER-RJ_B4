import 'package:flutter/material.dart';
import 'package:whatsup/utils/color_contraint.dart';

class NotificationTile extends StatelessWidget {
  NotificationTile({super.key, required this.tileText, required this.tileFunc});
  String tileText;
  Function() tileFunc;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
          onTap: () {
            tileFunc();
          },
          child: ListTile(tileColor: ColorContraint.tileColor,
            title: Text(tileText),
          )),
    );
  }
}
