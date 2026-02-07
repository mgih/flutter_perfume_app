import 'package:flutter/material.dart';
import '../model/perfume.dart';
import '../model/cart.dart';
import 'cart.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _search = '';
  PerfumeCategory? _selectedCategory;
  String? _selectedBrand;
  final List<CartItem> _cart = [];

  List<Perfume> get _filteredPerfumes {
    return perfumeList.where((p) {
      final matchSearch = _search.isEmpty ||
          p.name.toLowerCase().contains(_search.toLowerCase()) ||
          p.brand.toLowerCase().contains(_search.toLowerCase());
      final matchCat =
          _selectedCategory == null || p.category == _selectedCategory;
      final matchBrand =
          _selectedBrand == null || p.brand == _selectedBrand;
      return matchSearch && matchCat && matchBrand;
    }).toList();
  }

  void _toggleCategory(PerfumeCategory? cat) {
    setState(() {
      if (_selectedCategory == cat) {
        _selectedCategory = null;
      } else {
        _selectedCategory = cat;
      }
    });
  }

  void _addToCart(Perfume perfume) {
    setState(() {
      final existing =
          _cart.where((c) => c.perfume.id == perfume.id).toList();
      if (existing.isEmpty) {
        _cart.add(CartItem(perfume: perfume, quantity: 1));
      } else {
        existing.first.quantity += 1;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${perfume.name} ajouté au panier'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredPerfumes;
    final brands = {for (final p in perfumeList) p.brand}.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text('Perfume Shop'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Recherche
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: (value) => setState(() => _search = value),
              decoration: InputDecoration(
                hintText: 'Rechercher un parfum ou une marque',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Filtre marque
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Row(
              children: [
                const Text('Marque : '),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedBrand,
                  hint: const Text('Toutes'),
                  items: [
                    const DropdownMenuItem<String>(
                      value: null,
                      child: Text('Toutes'),
                    ),
                    ...brands.map(
                      (b) => DropdownMenuItem<String>(
                        value: b,
                        child: Text(b),
                      ),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedBrand = value;
                    });
                  },
                ),
              ],
            ),
          ),

          // Filtres catégorie
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
            child: Row(
              children: [
                _CategoryFilterChip(
                  label: 'Homme',
                  selected: _selectedCategory == PerfumeCategory.homme,
                  onTap: () => _toggleCategory(PerfumeCategory.homme),
                ),
                _CategoryFilterChip(
                  label: 'Femme',
                  selected: _selectedCategory == PerfumeCategory.femme,
                  onTap: () => _toggleCategory(PerfumeCategory.femme),
                ),
                _CategoryFilterChip(
                  label: 'Mixte',
                  selected: _selectedCategory == PerfumeCategory.mixte,
                  onTap: () => _toggleCategory(PerfumeCategory.mixte),
                ),
              ],
            ),
          ),

          // Grille produits
          Expanded(
            child: GridView.builder(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.72,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final perfume = items[index];
                return _PerfumeGridCard(
                  perfume: perfume,
                  onAddToCart: () => _addToCart(perfume),
                  onOpen: () {
                    Navigator.pushNamed(
                      context,
                      '/details',
                      arguments: perfume,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      // FAB panier
      floatingActionButton: Stack(
        alignment: Alignment.topRight,
        children: [
          FloatingActionButton(
            backgroundColor: Colors.blueGrey,
            child: const Icon(Icons.shopping_bag_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartScreen(items: _cart),
                ),
              );
            },
          ),
          if (_cart.isNotEmpty)
            Positioned(
              right: 0,
              top: 0,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Colors.red,
                child: Text(
                  _cart.length.toString(),
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: Colors.blueGrey.shade700,
        labelStyle: TextStyle(
          color: selected ? Colors.white : Colors.blueGrey.shade700,
        ),
        backgroundColor: Colors.white,
      ),
    );
  }
}

class _PerfumeGridCard extends StatelessWidget {
  final Perfume perfume;
  final VoidCallback onAddToCart;
  final VoidCallback onOpen;

  const _PerfumeGridCard({
    super.key,
    required this.perfume,
    required this.onAddToCart,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onOpen,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
              child: perfume.imageUrl.startsWith('assets/')
                  ? Image.asset(
                      perfume.imageUrl,
                      height: 110,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 110,
                          color: Colors.grey[300],
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.local_florist,
                            size: 40,
                            color: Colors.blueGrey,
                          ),
                        );
                      },
                    )
                  : Image.network(
                      perfume.imageUrl,
                      height: 110,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 110,
                          color: Colors.grey[300],
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.local_florist,
                            size: 40,
                            color: Colors.blueGrey,
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                perfume.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                perfume.brand,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[700],
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
              child: Text(
                perfume.size,
                style: TextStyle(fontSize: 11, color: Colors.grey[600]),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (perfume.oldPrice != null)
                        Text(
                          '${perfume.oldPrice!.toStringAsFixed(2)} €',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      Text(
                        '${perfume.price.toStringAsFixed(2)} €',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_shopping_cart, size: 18),
                    color: Colors.blueGrey,
                    onPressed: onAddToCart,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
