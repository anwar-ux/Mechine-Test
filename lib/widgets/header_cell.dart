// header cell widget
import 'package:flutter/material.dart';

class HeaderCell extends StatelessWidget {
  final String text;
  final bool addRightBorder;
  final double width;
  const HeaderCell(this.text, {super.key, this.addRightBorder = false, this.width = double.infinity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        border: addRightBorder
            ? Border(
                right: BorderSide(color: Color(0xFF112B64), width: 1),
              )
            : null,
      ),
      padding: const EdgeInsets.all(10),
      child: Text(
        text,
        style: const TextStyle(color: Color(0xFF112B64)),
        textAlign: TextAlign.center,
      ),
    );
  }
}