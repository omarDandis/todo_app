// ignore_for_file: sort_child_properties_last

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class TodoCard extends StatelessWidget {
  final String varTitle;
  final bool doneOrNot;
  TodoCard({required this.varTitle,
  required this.doneOrNot}); 
  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: 0.92,
      child: Container(
        margin: EdgeInsets.only(top: 20),
        padding: EdgeInsets.all(22),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [ 
            Text(varTitle, style: TextStyle(color: Colors.white, fontSize: 22)),
            Icon(
              doneOrNot ? Icons.check: Icons.close,
              size: 22,
              color: doneOrNot ? Colors.green[400]: Colors.red ,
            ),
          ],
        ),
        decoration: BoxDecoration(
          color: Color.fromRGBO(209, 234, 224, 0.2),
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}