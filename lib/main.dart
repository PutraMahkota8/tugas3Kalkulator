import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator BMI',
      home: KalkulatorScreen(),
    );
  }
}

class KalkulatorScreen extends StatefulWidget {
  const KalkulatorScreen({super.key});

  @override
  State<KalkulatorScreen> createState() => _KalkulatorScreenState();
}

class _KalkulatorScreenState extends State<KalkulatorScreen> {
  final _berat = TextEditingController();
  final _tinggi = TextEditingController();
  String _gender = 'Laki-laki';

  double? _hasil;
  String? _keterangan;

  void hitungBMI() {
    final double weight = double.tryParse(_berat.text) ?? 0;
    final double height = double.tryParse(_tinggi.text) ?? 0;

    setState(() {
      if (weight > 0 && height > 0) {
        final double heightMeter = height / 100;
        final double bmi = weight / (heightMeter * heightMeter);
        _hasil = bmi;

        if (_gender == 'Laki-laki') {
          if (bmi < 18.5) {
            _keterangan = "Kekurangan berat badan";
          } else if (bmi < 25) {
            _keterangan = "Berat badan ideal";
          } else if (bmi < 30) {
            _keterangan = "Kelebihan berat badan";
          } else {
            _keterangan = "Obesitas";
          }
        } else {
          // Sedikit lebih rendah untuk perempuan
          if (bmi < 18) {
            _keterangan = "Kekurangan berat badan";
          } else if (bmi < 24) {
            _keterangan = "Berat badan ideal";
          } else if (bmi < 29) {
            _keterangan = "Kelebihan berat badan";
          } else {
            _keterangan = "Obesitas";
          }
        }
      } else {
        _hasil = null;
        _keterangan = "Masukkan data yang valid";
      }
    });
  }

  void resetForm() {
    setState(() {
      _berat.clear();
      _tinggi.clear();
      _hasil = null;
      _keterangan = null;
      _gender = 'Laki-laki';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 235, 99, 140),
      appBar: AppBar(
        title: const Text(
          'Kalkulator BMI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 235, 99, 140),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 8,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  'Masukkan Data Anda',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 233, 121, 140),
                  ),
                ),
                const SizedBox(height: 20),

                // Jenis Kelamin
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Radio<String>(
                      value: 'Laki-laki',
                      groupValue: _gender,
                      onChanged: (value) {
                        setState(() {
                          _gender = value!;
                        });
                      },
                    ),
                    const Text('Laki-laki'),
                    const SizedBox(width: 20),
                    Radio<String>(
                      value: 'Perempuan',
                      groupValue: _gender,
                      onChanged: (value) {
                        setState(() {
                          _gender = value!;
                        });
                      },
                    ),
                    const Text('Perempuan'),
                  ],
                ),

                const SizedBox(height: 10),
                TextField(
                  controller: _berat,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Berat Badan (Kg)',
                    prefixIcon: const Icon(Icons.monitor_weight),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _tinggi,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Tinggi Badan (Cm)',
                    prefixIcon: const Icon(Icons.height),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 25),

                // Tombol Hitung & Reset
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: hitungBMI,
                      icon: const Icon(Icons.calculate),
                      label: const Text("Hitung"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 233, 121, 140),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 25, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: resetForm,
                      icon: const Icon(Icons.refresh),
                      label: const Text("Reset"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 201, 79, 79),
                        foregroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 25, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // Hasil BMI
                if (_hasil != null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.blue[100],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "BMI Anda: ${_hasil!.toStringAsFixed(1)}",
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _keterangan ?? "",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  const Text(
                    "Masukkan data untuk menghitung BMI",
                    style: TextStyle(color: Colors.black54),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}