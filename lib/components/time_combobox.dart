import 'package:flutter/material.dart';

class TimeComboBox extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final String? initialValue;

  const TimeComboBox({Key? key, this.onChanged, this.initialValue})
      : super(key: key);

  @override
  State<TimeComboBox> createState() => _TimeComboBoxState();
}

class _TimeComboBoxState extends State<TimeComboBox> {
  late String _selectedTime;
  final List<String> _timeOptions = List.generate(
    12,
    (index) => '${index + 8}:00',
  );

  @override
  void initState() {
    super.initState();
    _selectedTime =
        widget.initialValue ?? _timeOptions.first; // Imposta il valore iniziale
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      // Imposta a false per limitare la larghezza del combobox
      isExpanded: false,
      // Imposta la altezza massima del combobox una volta premuto
      menuMaxHeight: 150,
      value: _selectedTime,
      onChanged: (String? newValue) {
        setState(() {
          _selectedTime = newValue!;
        });
        if (widget.onChanged != null) {
          widget.onChanged!(_selectedTime);
        }
      },
      items: _timeOptions.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }
}
