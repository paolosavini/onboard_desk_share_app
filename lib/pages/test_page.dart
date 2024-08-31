import 'package:flutter/material.dart';

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header personalizzato al posto dell'AppBar
              const SizedBox(height: 40), // Spazio in alto
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.event,
                      size: 50,
                      color: Colors.blue[700],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Prenota il tuo evento',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Sezione delle Cards di prenotazione
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildBookingCard(
                    context,
                    icon: Icons.meeting_room,
                    title: 'Stanza Studio',
                    description: 'Prenota una stanza per studiare',
                  ),
                  _buildBookingCard(
                    context,
                    icon: Icons.computer,
                    title: 'Laboratorio',
                    description: 'Prenota una postazione in laboratorio',
                  ),
                  _buildBookingCard(
                    context,
                    icon: Icons.library_books,
                    title: 'Biblioteca',
                    description: 'Prenota un posto in biblioteca',
                  ),
                  _buildBookingCard(
                    context,
                    icon: Icons.directions_run,
                    title: 'Attività Sportive',
                    description: 'Prenota una sessione sportiva',
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Sezione Attività Recenti o Conferma Prenotazione
              Text(
                'Le tue prenotazioni',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 10),
              ListTile(
                leading: Icon(Icons.check_circle, color: Colors.green[700]),
                title: const Text('Prenotazione "Biblioteca" confermata'),
                subtitle: const Text('3 giorni fa'),
              ),
              const Divider(),
              ListTile(
                leading:
                    Icon(Icons.assignment_turned_in, color: Colors.blue[700]),
                title: const Text('Prenotazione "Stanza Studio" confermata'),
                subtitle: const Text('1 giorno fa'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Funzione per costruire le card di prenotazione
  Widget _buildBookingCard(BuildContext context,
      {required IconData icon,
      required String title,
      required String description}) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 4,
      child: InkWell(
        onTap: () {
          // Azione quando la card viene cliccata
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: Colors.blueGrey[700],
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 5),
              Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
