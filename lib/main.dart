import 'package:flutter/material.dart';
import 'package:calendar_carousel/calendar_carousel.dart';
import 'package:intl/intl.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Спортивный календарь',
      theme: ThemeData(primarySwatch: Colors.green),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime _selectedDate = DateTime.now();

  void _onDateChanged(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Календарь тренировок'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // calendar
            Expanded(
              child: CalendarCarousel(
                initialDate: DateTime.now(),
                onDateChanged: _onDateChanged,
                showArrows: true,
                showDaysOfWeekNamesRow: true,
                showDaysOfWeekNamesRowSeparator: true,
                showDaysOfWeekNamesRowShortNames: false,
                dayItemShapeType: DayItemShapeType.circle,
                dayItemTextStyleWhenSelected: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                dayItemBackgroundColorWhenSelected: Colors.green,
              ),
            ),
            SizedBox(height: 20),
            // Select date and action
            Text(
              'Выбранная дата: ${DateFormat('DD.MM.YYYY').format(_selectedDate)}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // add logic for adding and vieweng a worckout
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Тренировка на ${DateFormat('dd.MM.yyyy').format(_selectedDate)}')),
                );
              },
              child: Text('Добавить тренировку'),
            ),
          ],
        ),
      ),
    );
  }
}