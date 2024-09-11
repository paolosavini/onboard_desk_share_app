import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.home,
                      size: 50,
                      color: Colors.blue[700],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Benvenuto, Mario Rossi!',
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

              // Sezione delle Cards
              LayoutBuilder(
                builder: (context, constraints) {
                  // Calcolo il numero di colonne in base alla larghezza dello schermo
                  int crossAxisCount = constraints.maxWidth >= 700 ? 4 : 2;

                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildHomeCard(
                        context,
                        icon: Icons.schedule,
                        title: 'Orario Lezioni',
                        description: "Visualizza l'orario completo",
                      ),
                      _buildHomeCard(
                        context,
                        icon: Icons.assignment,
                        title: 'Esami',
                        description: 'Consulta i prossimi esami',
                      ),
                      _buildHomeCard(
                        context,
                        icon: Icons.event,
                        title: 'Eventi',
                        description: 'Scopri gli eventi futuri',
                      ),
                      _buildHomeCard(
                        context,
                        icon: Icons.book,
                        title: 'Materiali Didattici',
                        description: 'Accedi ai materiali',
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 30),

              // Sezione Notifiche o Attività Recenti
              Text(
                'Attività Recenti',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 10),
              ListTile(
                leading: Icon(Icons.check_circle, color: Colors.green[700]),
                title: const Text(
                    'Progetto di "Programmazione di Dispositivi Mobili e Interfacce Utente" consegnato!'),
                subtitle: const Text('2 giorni fa'),
              ),
              const Divider(),
              ListTile(
                leading:
                    Icon(Icons.assignment_turned_in, color: Colors.blue[700]),
                title: const Text(
                    'Nuovo esame pubblicato: "Fondamenti di Intelligenza Artificiale"'),
                subtitle: const Text('3 giorni fa'),
              ),
              const Divider(),
              ListTile(
                leading: Icon(Icons.event, color: Colors.red[700]),
                title: const Text('Evento: "Giornata delle Matricole"'),
                subtitle: const Text('5 giorni fa'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Funzione per creare Cards nella Home
  Widget _buildHomeCard(BuildContext context,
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
                textAlign: TextAlign.center,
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
