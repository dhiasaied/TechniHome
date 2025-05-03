import 'package:flutter/material.dart';
import '../models/equipement.dart';
import '../services/equipement_service.dart';

class ViewEquipement extends StatefulWidget {
  final int? pieceId;

  const ViewEquipement({Key? key, this.pieceId}) : super(key: key);

  @override
  _ViewEquipementState createState() => _ViewEquipementState();
}

class _ViewEquipementState extends State<ViewEquipement> {
  final DatabaseService _databaseService = DatabaseService();
  final TextEditingController _libelleController = TextEditingController();
  final TextEditingController _quantiteController = TextEditingController();
  final TextEditingController _numeroController = TextEditingController();

  @override
  void dispose() {
    _libelleController.dispose();
    _quantiteController.dispose();
    _numeroController.dispose();
    super.dispose();
  }

  Future<void> _addEquipement() async {
    if (_libelleController.text.isEmpty ||
        _quantiteController.text.isEmpty ||
        _numeroController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    final equipement = Equipement(
      idPiece: widget.pieceId ?? 0,
      libelle: _libelleController.text,
      quantite: int.parse(_quantiteController.text),
      numeroEquipements: _numeroController.text,
    );

    await _databaseService.insertEquipement(equipement);
    _clearFields();
    setState(() {}); // Refresh the list
  }

  void _clearFields() {
    _libelleController.clear();
    _quantiteController.clear();
    _numeroController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipment Management'),
        backgroundColor: const Color(0xFFE32636),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _libelleController,
                      decoration: const InputDecoration(
                        labelText: 'Equipment Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _quantiteController,
                      decoration: const InputDecoration(
                        labelText: 'Quantity',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _numeroController,
                      decoration: const InputDecoration(
                        labelText: 'Equipment Number',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _addEquipement,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      ),
                      child: const Text('Add Equipment'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Equipement>>(
              future: _databaseService.getEquipements(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                final equipements = snapshot.data ?? [];
                if (equipements.isEmpty) {
                  return const Center(child: Text('No equipment found'));
                }

                return ListView.builder(
                  itemCount: equipements.length,
                  itemBuilder: (context, index) {
                    final equipement = equipements[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: ListTile(
                        title: Text(equipement.libelle),
                        subtitle: Text(
                          'Quantity: ${equipement.quantite}\nNumber: ${equipement.numeroEquipements}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                // TODO: Implement edit functionality
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () async {
                                await _databaseService
                                    .deleteEquipement(equipement.id!);
                                setState(() {}); // Refresh the list
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
