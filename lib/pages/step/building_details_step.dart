import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:progetto_esame/pages/booking_details.dart';

class BuildingDetailsStep extends StatelessWidget {
  final BookingDetails bookingDetails;
  final PageController pageController;

  const BuildingDetailsStep({
    super.key,
    required this.bookingDetails,
    required this.pageController,
  });

  DateTime combineDateAndTime(DateTime date, String time) {
    final timeParts = time.split(":");
    final hours = int.parse(timeParts[0]);
    final minutes = int.parse(timeParts[1]);
    return DateTime(date.year, date.month, date.day, hours, minutes);
  }

  Future<int> _getRemainingCount(
      String buildingId, String buildingName, String itemType) async {
    String formattedDate =
        DateFormat('yyyy-MM-dd').format(bookingDetails.selectedDate!);

    // Recupera le prenotazioni esistenti per l'edificio selezionato
    QuerySnapshot reservationsSnapshot = await FirebaseFirestore.instance
        .collection('prenotazioni')
        .where('Edificio', isEqualTo: buildingName)
        .where('Tipologia', isEqualTo: itemType)
        .where('Data', isEqualTo: formattedDate)
        .get();

    int bookedCount = 0;

    DateTime startTime = combineDateAndTime(
        bookingDetails.selectedDate!, bookingDetails.startTime!);
    DateTime endTime = combineDateAndTime(
        bookingDetails.selectedDate!, bookingDetails.endTime!);

    for (var reservation in reservationsSnapshot.docs) {
      var reservationData = reservation.data() as Map<String, dynamic>;
      DateTime reservationDate =
          DateFormat('yyyy-MM-dd').parse(reservationData['Data']);
      DateTime reservationStart =
          combineDateAndTime(reservationDate, reservationData['Inizio']);
      DateTime reservationEnd =
          combineDateAndTime(reservationDate, reservationData['Fine']);

      if ((startTime.isBefore(reservationEnd) &&
              endTime.isAfter(reservationStart)) ||
          (startTime.isAtSameMomentAs(reservationStart) &&
              endTime.isAtSameMomentAs(reservationEnd))) {
        bookedCount++;
      }
    }

    // Recupera l'edificio per ottenere il numero totale di sale/scrivanie
    DocumentSnapshot buildingSnapshot = await FirebaseFirestore.instance
        .collection('edifici')
        .doc(buildingId)
        .get();

    var buildingData = buildingSnapshot.data() as Map<String, dynamic>;
    int totalItems = itemType == 'Sala riunioni'
        ? buildingData['Sale']
        : buildingData['Scrivanie'];

    int remainingCount = totalItems - bookedCount;
    return remainingCount;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
            .collection('edifici')
            .doc(bookingDetails.selectedBuildingId)
            .get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text('Edificio non trovato'));
          }

          var buildingData = snapshot.data!.data() as Map<String, dynamic>;
          var nome = buildingData['Nome'];
          var indirizzo = buildingData['Indirizzo'];
          var piani = buildingData['Piani'];
          var sale = buildingData['Sale'];
          var scrivanie = buildingData['Scrivanie'];
          var piantinaUrl = buildingData['PiantinaUrl'];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: [
                      const TextSpan(
                        text: 'Nome: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: nome),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: [
                      const TextSpan(
                        text: 'Indirizzo: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: indirizzo),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: [
                      const TextSpan(
                        text: 'Piani: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: piani.toString()),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: [
                      const TextSpan(
                        text: 'Sale: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: sale.toString()),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: [
                      const TextSpan(
                        text: 'Scrivanie: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: scrivanie.toString()),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                FutureBuilder<int>(
                  future: _getRemainingCount(bookingDetails.selectedBuildingId!,
                      nome, bookingDetails.itemType!),
                  builder: (context, remainingSnapshot) {
                    if (remainingSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }
                    if (remainingSnapshot.hasError) {
                      return Text('Errore: ${remainingSnapshot.error}');
                    }
                    if (!remainingSnapshot.hasData) {
                      return const Text('Dati non disponibili');
                    }

                    String remainingText =
                        bookingDetails.itemType == 'Sala riunioni'
                            ? 'SALE RIMANENTI: '
                            : 'SCRIVANIE RIMANENTI: ';

                    return RichText(
                      text: TextSpan(
                        style: DefaultTextStyle.of(context).style,
                        children: [
                          TextSpan(
                            text: remainingText,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(text: remainingSnapshot.data.toString()),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                piantinaUrl != null
                    ? Image.network(piantinaUrl)
                    : const Text('Piantina non disponibile'),
              ],
            ),
          );
        },
      ),
    );
  }
}
