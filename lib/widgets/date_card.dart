import 'package:flutter/material.dart';

class DateCard extends StatelessWidget {
  const DateCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFFA067EA),
      child: Container(
        alignment: Alignment.center,
        height: 70,
        width: 70,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "14",
                style: TextStyle(
                    color: Colors.white
                ),
              ),
              Text(
                "Mon",
                style: TextStyle(
                    color: Colors.white
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}