import 'package:flutter/material.dart';

class TimeComboBox extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final String? initialValue;
  final List<String> timeOptions;

  const TimeComboBox(
      {Key? key, this.onChanged, this.initialValue, required this.timeOptions})
      : super(key: key);

  @override
  State<TimeComboBox> createState() => _TimeComboBoxState();
}

class _TimeComboBoxState extends State<TimeComboBox> {
  late String _selectedTime;

  @override
  void initState() {
    super.initState();
    // Assicura che ci sia almeno un'opzione disponibile
    if (widget.timeOptions.isNotEmpty) {
      _selectedTime = widget.initialValue ?? widget.timeOptions.first;
    } else {
      // Assegna un valore predefinito se l'elenco è vuoto
      _selectedTime = '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      // Imposta a false per limitare la larghezza del combobox
      isExpanded: false,
      // Imposta la altezza massima del combobox una volta premuto
      menuMaxHeight: 150,
      value: _selectedTime.isNotEmpty ? _selectedTime : null,
      onChanged: (String? newValue) {
        setState(() {
          _selectedTime = newValue!;
        });
        if (widget.onChanged != null) {
          widget.onChanged!(_selectedTime);
        }
      },
      items: widget.timeOptions.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }
}
