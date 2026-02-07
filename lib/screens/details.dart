import 'package:flutter/material.dart';
import '../model/perfume.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  String _categoryText(PerfumeCategory c) {
    switch (c) {
      case PerfumeCategory.homme:
        return 'Homme';
      case PerfumeCategory.femme:
        return 'Femme';
      case PerfumeCategory.mixte:
        return 'Mixte';
    }
  }

  @override
  Widget build(BuildContext context) {
    final perfume =
        ModalRoute.of(context)!.settings.arguments as Perfume;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: Text(perfume.name),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: perfume.imageUrl.isNotEmpty
                  ? Image.asset(
                perfume.imageUrl,
                width: double.infinity,
                height: 260,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return SizedBox(
                    width: double.infinity,
                    height: 260,
                    child: Center(
                      child: Text(
                        'Image non trouvée',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  );
                },
              )
                  : SizedBox(
                width: double.infinity,
                height: 260,
                child: Center(
                  child: Text(
                    'Image non trouvée',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
            Text(
              perfume.name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              perfume.brand,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),

            // Taille (ml)
            Text(
              perfume.size,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 6),

            // Prix barré + prix actuel
            if (perfume.oldPrice != null)
              Text(
                '${perfume.oldPrice!.toStringAsFixed(2)} €',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            Text(
              '${perfume.price.toStringAsFixed(2)} €',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),

            const SizedBox(height: 18),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                _ChipInfo(
                  icon: Icons.person,
                  label: _categoryText(perfume.category),
                ),
                _ChipInfo(icon: Icons.category, label: perfume.family),
                _ChipInfo(icon: Icons.wb_sunny, label: perfume.season),
              ],
            ),
            const SizedBox(height: 16),
            _InfoCard(
              title: 'Notes principales',
              content: perfume.notes,
              icon: Icons.spa,
            ),
            const SizedBox(height: 16),
            _InfoCard(
              title: 'Description',
              content: perfume.description,
              icon: Icons.description_outlined,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${perfume.name} ajouté au panier (demo).',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Ajouter au panier'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChipInfo extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ChipInfo({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16, color: Colors.blueGrey),
      label: Text(label),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;

  const _InfoCard({
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blueGrey),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
