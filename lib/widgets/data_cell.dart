// data cell widget
import 'package:flutter/material.dart';

class StudentsDataCell extends StatelessWidget {
  final String text;
  final bool addRightBorder;
  final bool isActions;
  final Widget? child;
  final double width;

  const StudentsDataCell(this.text, {super.key, this.addRightBorder = false, this.isActions = false, this.child, this.width = double.infinity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        border: addRightBorder
            ? Border(
                right: BorderSide(color: Color(0xFF112B64), width: 0.7),
              )
            : null,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: isActions
          ? child
          : Text(
              text,
              textAlign: TextAlign.center,
            ),
    );
  }
}
