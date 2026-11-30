import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

/// Halaman detail untuk menampilkan seluruh atribut dari satu [Experience] terpilih.
class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({required this.experience, super.key});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tampilkan gambar thumbnail hanya apabila URL tidak kosong
            if (experience.thumbnail.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  experience.thumbnail,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 200,
                      color: Colors.grey.shade200,
                      alignment: Alignment.center,
                      child: const Icon(Icons.broken_image, size: 48),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Nama perusahaan / institusi
            Text(
              experience.title,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Posisi / jabatan
            if (experience.jobTitle.isNotEmpty) ...[
              Text(
                'Job Title',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(experience.jobTitle),
              const SizedBox(height: 16),
            ],

            // Kategori pengalaman
            Text(
              'Category',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(experience.category),
            const SizedBox(height: 16),

            // Periode waktu (started_at, ended_at, dan status ongoing)
            Text(
              'Period',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Started: ${experience.startedAt ?? '-'}'
              '\nEnded: ${experience.isOngoing ? 'Ongoing' : (experience.endedAt ?? '-')}',
            ),
            const SizedBox(height: 16),

            // Ringkasan pengalaman
            if (experience.summary.isNotEmpty) ...[
              Text(
                'Summary',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(experience.summary),
              const SizedBox(height: 16),
            ],

            // Konten detail pengalaman jika tersedia
            if (experience.content.isNotEmpty) ...[
              Text(
                'Content',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(experience.content),
            ],
          ],
        ),
      ),
    );
  }
}
