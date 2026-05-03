import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart'; // Este archivo lo creó el asistente automáticamente

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MaterialApp(home: PantallaMujerEterna()));
}

class PantallaMujerEterna extends StatefulWidget {
  @override
  _PantallaMujerEternaState createState() => _PantallaMujerEternaState();
}

class _PantallaMujerEternaState extends State<PantallaMujerEterna> {
  // Estos controladores "leen" lo que escribes en los cuadros
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _detalleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Eterna - Registro Real")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(controller: _nombreController, decoration: InputDecoration(labelText: "Nombre de la usuaria")),
            TextField(controller: _detalleController, decoration: InputDecoration(labelText: "Motivo de la cita")),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Guardar en Cita Medica"),
              onPressed: () {
                // CRUD: CREATE con datos reales
                FirebaseFirestore.instance.collection('autorizaciones').add({
                  'usuario': _nombreController.text,
                  'detalle': _detalleController.text,
                  'fecha': DateTime.now().toString(),
                });
                // Limpiar cuadros después de guardar
                _nombreController.clear();
                _detalleController.clear();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("¡Cita guardada con éxito!")));
              },
            ),
          ],
        ),
      ),
    );
  }
}