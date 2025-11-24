import 'package:flutter/material.dart';

class RatingWidget extends StatefulWidget {
  @override
  _RatingWidgetState createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> {
  int rating = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Rate Your Energy",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (i) {
            int index = i + 1;
            return GestureDetector(
              onTap: () {
                setState(() {
                  rating = index;
                });
              },
              child: AnimatedScale(
                scale: rating >= index ? 1.2 : 1.0,
                duration: Duration(milliseconds: 200),
                child: Icon(
                  rating >= index ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 35,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
