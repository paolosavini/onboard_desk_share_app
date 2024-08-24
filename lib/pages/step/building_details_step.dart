import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:progetto_esame/pages/booking_details.dart';

class BuildingDetailsStep extends StatefulWidget {
  final BookingDetails bookingDetails;
  final PageController pageController;

  const BuildingDetailsStep({
    super.key,
    required this.bookingDetails,
    required this.pageController,
  });

  @override
  BuildingDetailsStepState createState() => BuildingDetailsStepState();
}

class BuildingDetailsStepState extends State<BuildingDetailsStep> {
  DateTime combineDateAndTime(DateTime date, String time) {
    final timeParts = time.split(":");
    final hours = int.parse(timeParts[0]);
    final minutes = int.parse(timeParts[1]);
    return DateTime(date.year, date.month, date.day, hours, minutes);
  }

  Future<int> _getRemainingCount(
      String buildingId, String buildingName, String itemType) async {
    String formattedDate =
        DateFormat('yyyy-MM-dd').format(widget.bookingDetails.selectedDate!);

    // Recupera le prenotazioni esistenti per l'edificio selezionato
    QuerySnapshot reservationsSnapshot = await FirebaseFirestore.instance
        .collection('prenotazioni')
        .where('Edificio', isEqualTo: buildingName)
        .where('Tipologia', isEqualTo: itemType)
        .where('Data', isEqualTo: formattedDate)
        .get();

    int bookedCount = 0;

    DateTime startTime = combineDateAndTime(
        widget.bookingDetails.selectedDate!, widget.bookingDetails.startTime!);
    DateTime endTime = combineDateAndTime(
        widget.bookingDetails.selectedDate!, widget.bookingDetails.endTime!);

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

  void _showPiantinaDialog(BuildContext context, String piantinaUrl) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.zero,
          child: Stack(
            children: [
              FractionallySizedBox(
                widthFactor: 1.0,
                heightFactor: 0.8,
                alignment: Alignment.center,
                child: Container(
                  color: Colors.black,
                  child: Center(
                    child: Image.network(piantinaUrl),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Ottengo la larghezza dello schermo
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
            .collection('edifici')
            .doc(widget.bookingDetails.selectedBuildingId)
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
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      TextSpan(
                        text: nome,
                        style: const TextStyle(fontSize: 20),
                      ),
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
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      TextSpan(
                        text: indirizzo,
                        style: const TextStyle(fontSize: 20),
                      ),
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
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      TextSpan(
                        text: piani.toString(),
                        style: const TextStyle(fontSize: 20),
                      ),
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
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      TextSpan(
                        text: sale.toString(),
                        style: const TextStyle(fontSize: 20),
                      ),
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
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      TextSpan(
                        text: scrivanie.toString(),
                        style: const TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                FutureBuilder<int>(
                  future: _getRemainingCount(
                      widget.bookingDetails.selectedBuildingId!,
                      nome,
                      widget.bookingDetails.itemType!),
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
                        widget.bookingDetails.itemType == 'Sala riunioni'
                            ? 'SALE RIMANENTI: '
                            : 'SCRIVANIE RIMANENTI: ';

                    return RichText(
                      text: TextSpan(
                        style: DefaultTextStyle.of(context).style,
                        children: [
                          TextSpan(
                            text: remainingText,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                          TextSpan(
                            text: remainingSnapshot.data.toString(),
                            style: const TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                piantinaUrl != null
                    ? ElevatedButton(
                        onPressed: () {
                          _showPiantinaDialog(context, piantinaUrl);
                        },
                        child: const Text('Mostra la piantina'),
                      )
                    : const Text('Piantina non disponibile'),
                const SizedBox(height: 40),
                Center(
                  child: SizedBox(
                    // Utilizza il 80% della larghezza dello schermo
                    width: screenWidth * 0.8,
                    child: ElevatedButton(
                      onPressed: () {
                        widget.bookingDetails.selectedBuildingName = nome;
                        widget.bookingDetails.selectedBuildingAddress =
                            indirizzo;
                        widget.pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      child: const Text(
                        'Conferma Edificio',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
