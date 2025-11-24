import 'package:flutter/material.dart';
import 'RatingWidget.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final tasksController = TextEditingController();

  int sleepHours = 6; // default sleep
  int stressLevel = 3; // default stress
  String result = "";
  Color resultColor = Colors.transparent;

  bool isSleepDropdownOpen = false; // controls dropdown

  void calculateEnergyScore() {
    int tasks = int.tryParse(tasksController.text) ?? 0;

    int score = (sleepHours * 2) - (tasks * 2) - stressLevel;

    setState(() {
      if (score >= 5) {
        result = "High Productivity";
        resultColor = Colors.greenAccent.shade700;
      } else if (score >= -2) {
        result = "Average Productivity";
        resultColor = Colors.orangeAccent.shade700;
      } else {
        result = "Low Productivity";
        resultColor = Colors.redAccent.shade700;
      }
    });
  }

  Widget buildSleepDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hours of Sleep:",
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            setState(() {
              isSleepDropdownOpen = !isSleepDropdownOpen;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              color: Color(0xFFF2F4F8),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade400),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "$sleepHours hours",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Icon(
                  isSleepDropdownOpen
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 28,
                  color: Colors.black54,
                ),
              ],
            ),
          ),
        ),
        if (isSleepDropdownOpen)
          Container(
            margin: EdgeInsets.only(top: 4),
            padding: EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                    color: Colors.black26, blurRadius: 4, offset: Offset(0, 3))
              ],
            ),
            child: Column(
              children: List.generate(12, (index) {
                int hour = index + 1;
                return InkWell(
                  onTap: () {
                    setState(() {
                      sleepHours = hour;
                      isSleepDropdownOpen = false;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "$hour hours",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: sleepHours == hour
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: sleepHours == hour
                              ? Colors.blueAccent
                              : Colors.black87),
                    ),
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }

  Widget buildStressSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Stress Level:",
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        SizedBox(height: 10),
        Container(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            itemBuilder: (context, index) {
              int number = index + 1;
              bool isSelected = number == stressLevel;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    stressLevel = number;
                  });
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 6),
                  width: 50,
                  decoration: BoxDecoration(
                    color:
                    isSelected ? Colors.blueAccent : Colors.grey[300],
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: isSelected
                        ? [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(0, 3),
                      ),
                    ]
                        : [],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    number.toString(),
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : Colors.black87),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Energy & Productivity Predictor"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tasks input
              Text(
                "Number of Tasks:",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              SizedBox(height: 10),
              TextField(
                controller: tasksController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Enter tasks",
                  filled: true,
                  fillColor: Color(0xFFF2F4F8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 25),

              // Sleep dropdown
              buildSleepDropdown(),
              SizedBox(height: 25),

              // Stress horizontal selector
              buildStressSelector(),
              SizedBox(height: 25),

              // Predict button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: calculateEnergyScore,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    "Predict Productivity",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              SizedBox(height: 25),

              // Result box
              AnimatedContainer(
                duration: Duration(milliseconds: 400),
                curve: Curves.easeOut,
                padding: EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: resultColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: resultColor.withOpacity(0.6),
                    width: 2,
                  ),
                ),
                child: Text(
                  result,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: resultColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: 30),
              RatingWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
