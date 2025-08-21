import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import '../services/api_service.dart';
import '../models/turno.dart';

class EscaneoQRScreen extends StatefulWidget {
  const EscaneoQRScreen({super.key});
  @override
  State<EscaneoQRScreen> createState() => _EscaneoQRScreenState();
}

class _EscaneoQRScreenState extends State<EscaneoQRScreen> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  Turno? turno;
  bool escaneado = false;

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) async {
      if (!escaneado) {
        escaneado = true;
        controller.pauseCamera();
        final t = await ApiService.buscarTurnoPorQR(scanData.code!);
        setState(() => turno = t);
      }
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Escanear Código QR")),
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: QRView(key: qrKey, onQRViewCreated: _onQRViewCreated),
          ),
          const SizedBox(height: 20),
          if (turno != null) ...[
            Text("Nombre: ${turno!.nombre}"),
            Text("Estado: ${turno!.estado}"),
          ],
        ],
      ),
    );
  }
}
