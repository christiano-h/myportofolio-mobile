import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

/// Halaman Formulir Tambah Pengalaman Portofolio (Assignment 9).
/// Terintegrasi dengan POST /api/v1/experiences/ menggunakan autentikasi token.
class ExperienceFormPage extends StatefulWidget {
  const ExperienceFormPage({super.key});

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();

  String _title = '';
  String _jobTitle = '';
  String _category = 'internship';
  String _summary = '';
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isSubmitting = false;

  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();

  // Pemetaan nilai choice key ExperienceSerializer Django ke label tampilan UI
  static const Map<String, String> _categories = {
    'internship': 'Internship',
    'research': 'Research',
    'volunteer': 'Volunteer',
    'part-time': 'Part-Time',
    'full-time': 'Full-Time',
    'freelance': 'Freelance',
  };

  @override
  void dispose() {
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  /// Membuka pemilih tanggal kalender dan menyinkronkan nilai ke controller input.
  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime initial = isStartDate
        ? (_startDate ?? DateTime.now())
        : (_endDate ?? _startDate ?? DateTime.now());

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2010),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        final formatted =
            '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
        if (isStartDate) {
          _startDate = picked;
          _startDateController.text = formatted;
        } else {
          _endDate = picked;
          _endDateController.text = formatted;
        }
      });
    }
  }

  /// Memvalidasi formulir, memastikan autentikasi, mengirim POST ke /api/v1/experiences/,
  /// serta menangani ApiException (termasuk 401) dan konfirmasi sukses.
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    // Pastikan pengguna sudah terautentikasi sebelum mengirim data ke server
    final loggedIn = await ensureLoggedIn(context);
    if (!loggedIn || !mounted) return;

    final token = context.read<AuthState>().token;
    if (token == null) return;

    final newExperience = Experience(
      title: _title.trim(),
      jobTitle: _jobTitle.trim(),
      category: _category,
      summary: _summary.trim(),
      endedAt: _endDate?.toIso8601String(),
    );

    setState(() {
      _isSubmitting = true;
    });

    try {
      // Mengirim payload Experience baru ke backend DRF
      final created = await context.read<ApiClient>().createExperience(
        newExperience,
        token: token,
      );
      if (!mounted) return;

      // Menampilkan dialog konfirmasi dengan opsi kembali/menyegarkan daftar pengalaman
      await showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text(
              'Pengalaman Berhasil Disimpan!',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: SingleChildScrollView(
              child: ListBody(
                children: [
                  Text('Institusi: ${created.title}'),
                  const SizedBox(height: 4),
                  Text('Posisi: ${created.jobTitle}'),
                  const SizedBox(height: 4),
                  Text('Kategori: ${created.category}'),
                  const SizedBox(height: 4),
                  Text('Ringkasan: ${created.summary}'),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  _formKey.currentState!.reset();
                  setState(() {
                    _title = '';
                    _jobTitle = '';
                    _summary = '';
                    _startDate = null;
                    _endDate = null;
                    _startDateController.clear();
                    _endDateController.clear();
                  });
                },
                child: const Text('OK'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ExperienceListScreen(),
                    ),
                  );
                },
                child: const Text('Lihat Daftar'),
              ),
            ],
          );
        },
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.statusCode == 401) {
        // Pada status 401, hapus sesi token lokal lalu minta pengguna login kembali
        await context.read<AuthState>().logout();
        if (!mounted) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('Session expired (401). Please log in again.'),
            ),
          );
        await ensureLoggedIn(context);
      } else {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('Failed to create experience (${e.statusCode})'),
            ),
          );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Experience Form',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Input Nama Perusahaan / Institusi
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Contoh: Fakultas Ilmu Komputer UI',
                    labelText: 'Nama Perusahaan / Institusi',
                    prefixIcon: const Icon(Icons.business),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  onChanged: (value) => _title = value,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama institusi/perusahaan tidak boleh kosong!';
                    }
                    if (value.trim().length > 100) {
                      return 'Nama tidak boleh melebihi 100 karakter!';
                    }
                    return null;
                  },
                ),
              ),

              // Input Posisi / Jabatan
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Contoh: Software Engineer Intern',
                    labelText: 'Posisi / Jabatan',
                    prefixIcon: const Icon(Icons.badge),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  onChanged: (value) => _jobTitle = value,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Posisi/jabatan tidak boleh kosong!';
                    }
                    if (value.trim().length > 100) {
                      return 'Posisi tidak boleh melebihi 100 karakter!';
                    }
                    return null;
                  },
                ),
              ),

              // Pilihan Dropdown Kategori Pengalaman sesuai ExperienceSerializer
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Kategori Pengalaman',
                    prefixIcon: const Icon(Icons.category),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  initialValue: _category,
                  items: _categories.entries.map((entry) {
                    return DropdownMenuItem<String>(
                      value: entry.key,
                      child: Text(entry.value),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      _category = newValue ?? _category;
                    });
                  },
                ),
              ),

              // Input Tanggal Mulai dengan DatePicker
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: TextFormField(
                  controller: _startDateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: 'Tanggal Mulai',
                    hintText: 'Pilih tanggal mulai',
                    prefixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  onTap: () => _selectDate(context, true),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Tanggal mulai wajib dipilih!';
                    }
                    return null;
                  },
                ),
              ),

              // Input Tanggal Selesai dengan DatePicker (Opsional / Ongoing)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: TextFormField(
                  controller: _endDateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: 'Tanggal Selesai (Opsional jika masih berjalan)',
                    hintText: 'Pilih tanggal selesai',
                    prefixIcon: const Icon(Icons.event_available),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  onTap: () => _selectDate(context, false),
                  validator: (value) {
                    if (_startDate != null && _endDate != null) {
                      if (_endDate!.isBefore(_startDate!)) {
                        return 'Tanggal selesai tidak boleh sebelum tanggal mulai!';
                      }
                    }
                    return null;
                  },
                ),
              ),

              // Input Ringkasan Pengalaman (Multiline)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: TextFormField(
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText:
                        'Deskripsikan tanggung jawab dan pencapaian utama...',
                    labelText: 'Ringkasan Pengalaman',
                    alignLabelWithHint: true,
                    prefixIcon: const Icon(Icons.description),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  onChanged: (value) => _summary = value,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Ringkasan pengalaman tidak boleh kosong!';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 16.0),

              // Tombol Save terautentikasi dengan indikator loading
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(vertical: 14.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                onPressed: _isSubmitting ? null : _submit,
                child: _isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Save',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
              ),
              const SizedBox(height: 24.0),
            ],
          ),
        ),
      ),
    );
  }
}
