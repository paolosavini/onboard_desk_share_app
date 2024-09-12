# onboard_desk_share_app

Nome: Paolo

Cognome: Savini

Matricola: 331995

Titolo: Applicazione per la condivizione degli spazi universitari fra studenti.


L'idea alla base di questa applicazione è quella di poter prenotare con il proprio account una scrivania e/o una sala presso un edificio a scelta, allo scopo di studiare da soli o insieme ad amici/colleghi.
Inizialmente l'avevo pensata sia per enti privati che per studenti, ma poi man mano che andava avanti lo sviluppo o pensato di "snellire" la complessità del progetto prendendo solo gli stundenti dell'Università di Urbino come principali utilizzatori.
L'applicazione è stata sviluppata per la piattaforma Android, iOS e Web.

All'avvio dell'applicazione l'utente si trova davanti alla schermata di Login dove può inserire i dati del suo account,

![LoginPage](https://github.com/user-attachments/assets/a7afc0ab-833b-449c-b1bc-9f263a08be28)

se non lo possiede cliccando sulla voce 'Registrati adesso' può passare alla schermata di Registrazione in cui può registrarsi inserendo un'email e una password.

![RegisterPage](https://github.com/user-attachments/assets/79ef138e-d251-47d9-9eae-0b3fce2fa8dc) 



I dati verranno utilizzati dalla piattaforma Firebase per creare l'account.

![UtentiFirebase](https://github.com/user-attachments/assets/8e25fdde-4896-4c47-bedc-b28c30a4b8a7)


Una volta loggati ci si ritroverà nella HomePage dove l'utente troverà le principali notizie e informazioni utili del suo corso di studi.

![HomePage-mobile](https://github.com/user-attachments/assets/5bfd1480-ca47-44e7-b1f8-20d4a8c79da6)


Versione Tablet:

![HomePage-tablet](https://github.com/user-attachments/assets/5e59e292-b6ee-433b-9dd4-74b2b301613a)

Versione Web:

![HomePage-web](https://github.com/user-attachments/assets/bab6feae-1864-4336-b947-2fee6ea76552)


Tramite la BottomNavigationBar l'utente può navigare nella pagina Profilo dove può visualizzare le informazioni legati al suo Profilo in più è possibile fare 'Logout' tramite il pulsante in alto a destra.

![ProfilePage](https://github.com/user-attachments/assets/c435e86d-6633-4943-a9ef-d0aa113ea26d)

Versione Tablet:

![ProfilePage-tablet](https://github.com/user-attachments/assets/bb8d1170-73a7-4a0d-bb2c-86ec1d094771)

Versione Web:

![ProfilePage-web](https://github.com/user-attachments/assets/d6169b19-dac7-4800-8fd5-44f33d62cae6)


La funzionalità principale è quella descritta nella pagina Prenota in cui è possibile prenotare una scrivania o una sala

![BookingPage-step1](https://github.com/user-attachments/assets/10539c23-ae4a-4411-834a-f67faa8617a0)

Una volta scelto ciò che si vuole prenotare si passerà alla scelta della data e dell'orario

![BookingPage-step2](https://github.com/user-attachments/assets/ccf33101-77c5-4fe4-af8b-afe097e13c27)

Se non si seleziona nessuna data viene mostrato un errore a video tramite la FlushBar.

![BookingPage-step2b](https://github.com/user-attachments/assets/af394e9f-9ad9-44dc-aaaf-ff4004eafeb8)

Fatto questo si passerà alla scelta dell'edificio

![BookingPage-step3](https://github.com/user-attachments/assets/6c9a9eeb-13ee-4360-9b2a-21cc9b657ffe)

questi vengono caricati dal database presente sulla piattaforma Firebase

![EdificiFirebase](https://github.com/user-attachments/assets/c34d35cf-42ac-454f-a77d-3e5987107652)

Lo step successivo mostra all'utente i dettagli dell'edificio selezionato

![BookingPage-step4](https://github.com/user-attachments/assets/5d4b89a5-aadb-42cd-b52a-9b6344376090)

e allo stesso tempo viene fatto un calcolo con le prenotazioni presenti nel database Firestore per calcolare la disponibilità o meno dell'elemento che si vuole prenotare.

![PrenotazioniFirebase](https://github.com/user-attachments/assets/47fac668-ff15-4ec8-b02c-4a5f3db9eb74)

Si può consultare anche la mappa dell'edificio premendo il pulsante 'Mostra la piantina'.

![BookingPage-step4b](https://github.com/user-attachments/assets/ee79f981-be69-46a4-b440-09cc834e321b)

Una volta confermato l'edificio verrà mostrato il sommario della prenotazione che l'utente potrà confermare premendo il pulsante 'Conferma Prenotazione'.

![BookingPage-step5](https://github.com/user-attachments/assets/45a18d98-de6e-4187-8d00-172d7d3b17b1)

Una volta confermata la prenotazione l'applicazione navigherà nella HomePage mostrando una SnackBar che conferma il successo dell'operazione.

![BookingPage-step5b](https://github.com/user-attachments/assets/b9004e04-fc3b-4448-b2fc-ec9565dd5909)


Per quanto riguarda la 'UI/UX' ho utilizzato 2 layout differenti per rendere gli elementi della grafica 'responsive' in base alla risoluzione dei vari dispositivi, il primo 'phone_layout.dart' per i dispositivi mobile mentre il secondo 'tablet_pc_layout.dart' per tablet e pc.

Nei dispositivi mobile la navigazione delle 3 principali pagine (HomePage, BookingPage e ProfilePage) avviene tramite un BottomNavigationBar, mentre per i tablet e da pc ho utilizzato una SideBar.

La pagina più complessa è la BookingPage che è composta da un PageView in cui sono racchiusi i 5 step/schermate per effettuare la prenotazione.

Ho scelto di utilizzare la piattaforma Firebase per facilitare la gestione dell'autenticazione e la gestione degli utenti (firebase_auth: ^4.15.3 e firebase_core: ^2.24.2) in più tramite Firestore Database ho potuto creare e gestire la struttura del database a mio piacimento. (cloud_firestore: ^4.17.5 e firebase_database: ^10.4.4)

Per la widget calendario invece ho utilizzato (syncfusion_flutter_calendar: ^24.1.47) una widget opensource e (another_flushbar: ^1.10.24) per la FlushBar.
