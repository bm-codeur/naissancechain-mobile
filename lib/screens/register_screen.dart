import 'package:flutter/material.dart';
import '../services/qr_service.dart';
import '../services/birth_storage_service.dart';
import '../models/birth_record.dart';
import 'qr_display_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final prenom = TextEditingController();
  final date = TextEditingController();
  final lieu = TextEditingController();
  final pere = TextEditingController();
  final agePere = TextEditingController();
  final mere = TextEditingController();
  final ageMere = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  
                  // Header
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.child_care, color: Colors.white, size: 40),
                        const SizedBox(width: 15),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Nouvelle Naissance",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Enregistrement des informations",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Section Informations bébé
                  _buildSectionHeader("Informations du bébé", Icons.child_care),
                  const SizedBox(height: 15),
                  
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          buildField(name, "Nom"),
                          buildField(prenom, "Prénom"),
                          buildField(date, "Date de naissance"),
                          buildField(lieu, "Lieu de naissance"),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 25),
                  
                  // Section Père
                  _buildSectionHeader("Informations du père", Icons.person),
                  const SizedBox(height: 15),
                  
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          buildField(pere, "Nom du père"),
                          buildField(agePere, "Âge du père"),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 25),
                  
                  // Section Mère
                  _buildSectionHeader("Informations de la mère", Icons.pregnant_woman),
                  const SizedBox(height: 15),
                  
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          buildField(mere, "Nom de la mère"),
                          buildField(ageMere, "Âge de la mère"),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Bouton d'enregistrement
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _showSuccessDialog();
                        }
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.save),
                          SizedBox(width: 8),
                          Text("Enregistrer", style: TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Theme.of(context).primaryColor,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
      ],
    );
  }

  Widget buildField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: _getIconForField(label),
          filled: true,
          fillColor: Colors.grey[50],
        ),
        validator: (value) =>
            value!.isEmpty ? "Ce champ est obligatoire" : null,
      ),
    );
  }
  
  Icon _getIconForField(String label) {
    switch (label.toLowerCase()) {
      case 'nom':
      case 'nom du père':
      case 'nom de la mère':
        return const Icon(Icons.person_outline);
      case 'prénom':
        return const Icon(Icons.badge_outlined);
      case 'date de naissance':
        return const Icon(Icons.calendar_today_outlined);
      case 'lieu de naissance':
        return const Icon(Icons.location_on_outlined);
      case 'âge du père':
      case 'âge de la mère':
        return const Icon(Icons.cake_outlined);
      default:
        return const Icon(Icons.label_outline);
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle,
                  color: Colors.green[600],
                  size: 48,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Enregistrement Réussi!",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "La naissance a été enregistrée avec succès sur la blockchain.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Génération du QR Code en cours...",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _generateQRCode();
              },
              child: Text(
                "Voir le QR Code",
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _generateQRCode() async {
    final blockchainId = QRService.generateBlockchainId();
    final babyName = "${prenom.text} ${name.text}";
    final qrData = QRService.generateBirthCertificateData(
      babyName: babyName,
      birthDate: date.text,
      birthPlace: lieu.text,
      fatherName: pere.text,
      motherName: mere.text,
      blockchainId: blockchainId,
    );

    // Créer l'enregistrement de naissance
    final birthRecord = BirthRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      babyFirstName: prenom.text,
      babyLastName: name.text,
      birthDate: date.text,
      birthPlace: lieu.text,
      fatherName: pere.text,
      fatherAge: agePere.text,
      motherName: mere.text,
      motherAge: ageMere.text,
      blockchainId: blockchainId,
      registrationDate: DateTime.now(),
      qrCodeData: qrData,
    );

    // Sauvegarder dans l'historique
    try {
      final storageService = BirthStorageService();
      await storageService.saveBirthRecord(birthRecord);
      
      // Naviguer vers l'écran QR code
      if (mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => QRDisplayScreen(
              babyName: babyName,
              birthDate: date.text,
              birthPlace: lieu.text,
              fatherName: pere.text,
              motherName: mere.text,
              blockchainId: blockchainId,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors de la sauvegarde: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}