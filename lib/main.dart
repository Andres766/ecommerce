import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

// ════════════════════════════════════════════════════════════════
//  MODELS
// ════════════════════════════════════════════════════════════════

class Product {
  final int id;
  final String name;
  final String brand;
  final String description;
  final double price;
  final double oldPrice;
  final String emoji;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviews;
  final Color accentColor;
  final bool isFeatured;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.description,
    required this.price,
    required this.oldPrice,
    required this.emoji,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.accentColor,
    this.isFeatured = false,
  });
}

class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});
}

// ════════════════════════════════════════════════════════════════
//  DATA
// ════════════════════════════════════════════════════════════════

final List<Product> products = [
  Product(
    id: 1,
    name: 'MacBook Pro M3',
    brand: 'Apple',
    description:
        'Laptop de alto rendimiento con chip M3 de última generación. Pantalla Liquid Retina XDR de 14 pulgadas, hasta 22 horas de batería y 18 GB de memoria unificada.',
    price: 1899.99,
    oldPrice: 2199.99,
    emoji: '💻',
    imageUrl: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&q=80',
    category: 'Laptops',
    rating: 4.9,
    reviews: 5821,
    accentColor: const Color(0xFFFF6B35),
    isFeatured: true,
  ),
  Product(
    id: 2,
    name: 'Galaxy S24 Ultra',
    brand: 'Samsung',
    description:
        'Smartphone insignia con procesador Snapdragon 8 Gen 3, cámara de 200 MP con zoom óptico 10x y S Pen integrado. La experiencia móvil más avanzada del mercado.',
    price: 1199.00,
    oldPrice: 1399.00,
    emoji: '📱',
    imageUrl: 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=600&q=80',
    category: 'Smartphones',
    rating: 4.8,
    reviews: 9342,
    accentColor: const Color(0xFF00C9A7),
  ),
  Product(
    id: 3,
    name: 'WH-1000XM5',
    brand: 'Sony',
    description:
        'Audífonos inalámbricos con la mejor cancelación de ruido del mercado. 30 horas de batería, audio Hi-Res y carga rápida de 3 minutos para 3 horas de escucha.',
    price: 279.99,
    oldPrice: 349.99,
    emoji: '🎧',
    imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&q=80',
    category: 'Audio',
    rating: 4.9,
    reviews: 7105,
    accentColor: const Color(0xFF845EC2),
  ),
  Product(
    id: 4,
    name: 'iPad Pro 13"',
    brand: 'Apple',
    description:
        'Tablet profesional con chip M4, pantalla OLED Ultra Retina XDR y compatibilidad con Apple Pencil Pro. Potencia de laptop en formato ultradelgado.',
    price: 1099.00,
    oldPrice: 1299.00,
    emoji: '📲',
    imageUrl: 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=600&q=80',
    category: 'Tablets',
    rating: 4.7,
    reviews: 3487,
    accentColor: const Color(0xFFFF9671),
  ),
  Product(
    id: 5,
    name: 'RTX 4070 Ti',
    brand: 'NVIDIA',
    description:
        'Tarjeta gráfica de alto rendimiento con arquitectura Ada Lovelace. Ray tracing en tiempo real, DLSS 3 y 12 GB GDDR6X para gaming y creación de contenido.',
    price: 649.99,
    oldPrice: 799.99,
    emoji: '🖥️',
    imageUrl: 'https://images.unsplash.com/photo-1591488320449-011701bb6704?w=600&q=80',
    category: 'Componentes',
    rating: 4.8,
    reviews: 2910,
    accentColor: const Color(0xFFF9C80E),
  ),
  Product(
    id: 6,
    name: 'Apple Watch Ultra 2',
    brand: 'Apple',
    description:
        'Smartwatch de aventura con caja de titanio, pantalla más brillante de Apple, GPS de doble frecuencia y hasta 60 horas de batería. Resistente al agua hasta 100 m.',
    price: 749.00,
    oldPrice: 899.00,
    emoji: '⌚',
    imageUrl: 'https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=600&q=80',
    category: 'Wearables',
    rating: 4.6,
    reviews: 4120,
    accentColor: const Color(0xFF4ECDC4),
  ),
  Product(
    id: 7,
    name: 'AirPods Pro 2',
    brand: 'Apple',
    description:
        'Auriculares inalámbricos con cancelación activa de ruido de nueva generación, audio espacial personalizado y hasta 30 horas de batería con el estuche.',
    price: 219.00,
    oldPrice: 279.00,
    emoji: '🎵',
    imageUrl: 'https://images.unsplash.com/photo-1600294037681-c80b4cb5b434?w=600&q=80',
    category: 'Audio',
    rating: 4.8,
    reviews: 11230,
    accentColor: const Color(0xFF845EC2),
  ),
  Product(
    id: 8,
    name: 'Dell XPS 15',
    brand: 'Dell',
    description:
        'Laptop premium con pantalla OLED 4K táctil, procesador Intel Core i9, 32 GB RAM y 1 TB SSD. La máquina perfecta para creadores y profesionales.',
    price: 1749.00,
    oldPrice: 2099.00,
    emoji: '💻',
    imageUrl: 'https://images.unsplash.com/photo-1593642632559-0c6d3fc62b89?w=600&q=80',
    category: 'Laptops',
    rating: 4.7,
    reviews: 3210,
    accentColor: const Color(0xFFFF6B35),
  ),
];

const List<Map<String, dynamic>> categoryBanners = [
  {'label': 'Móviles y\nGadgets', 'emoji': '📱', 'color': 0xFF1A1A2E, 'accent': 0xFF00C9A7},
  {'label': 'Cámara y\nAccesorios', 'emoji': '📷', 'color': 0xFF2D2D44, 'accent': 0xFFFF9671},
  {'label': 'Gaming y\nConsolas', 'emoji': '🎮', 'color': 0xFF1A1A2E, 'accent': 0xFF845EC2},
];

// ════════════════════════════════════════════════════════════════
//  SHARED WIDGETS
// ════════════════════════════════════════════════════════════════

class _ProductImage extends StatelessWidget {
  final Product product;
  final double size;
  const _ProductImage({required this.product, this.size = 80});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      product.imageUrl,
      width: size,
      height: size,
      fit: BoxFit.contain,
      cacheWidth: size.toInt() * 2,
      headers: const {'User-Agent': 'Mozilla/5.0', 'Referer': 'https://unsplash.com'},
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              value: progress.expectedTotalBytes != null
                  ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                  : null,
              valueColor: AlwaysStoppedAnimation<Color>(
                product.accentColor.withOpacity(0.5),
              ),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => Center(
        child: Text(product.emoji, style: TextStyle(fontSize: size * 0.5)),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════
//  STATE
// ════════════════════════════════════════════════════════════════

class AppState extends ChangeNotifier {
  final List<CartItem> _cart = [];
  Product? _selectedProduct;
  int _currentTab = 0;
  final List<int> _wishlist = [];

  List<CartItem> get cart => _cart;
  Product? get selectedProduct => _selectedProduct;
  int get currentTab => _currentTab;
  List<int> get wishlist => _wishlist;

  int get cartCount => _cart.fold(0, (sum, item) => sum + item.quantity);
  double get cartTotal =>
      _cart.fold(0, (sum, item) => sum + item.product.price * item.quantity);

  void selectProduct(Product p) {
    _selectedProduct = p;
    _currentTab = 1;
    notifyListeners();
  }

  void setTab(int index) {
    _currentTab = index;
    notifyListeners();
  }

  void addToCart(Product p) {
    final existing = _cart.where((c) => c.product.id == p.id);
    if (existing.isNotEmpty) {
      existing.first.quantity++;
    } else {
      _cart.add(CartItem(product: p));
    }
    notifyListeners();
  }

  void removeFromCart(int productId) {
    _cart.removeWhere((c) => c.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(int productId, int delta) {
    final item = _cart.where((c) => c.product.id == productId);
    if (item.isNotEmpty) {
      item.first.quantity += delta;
      if (item.first.quantity <= 0) removeFromCart(productId);
    }
    notifyListeners();
  }

  void toggleWishlist(int productId) {
    if (_wishlist.contains(productId)) {
      _wishlist.remove(productId);
    } else {
      _wishlist.add(productId);
    }
    notifyListeners();
  }

  bool isInWishlist(int productId) => _wishlist.contains(productId);
}

// ════════════════════════════════════════════════════════════════
//  APP
// ════════════════════════════════════════════════════════════════

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StateProvider(
      state: AppState(),
      child: MaterialApp(
        title: 'TECHX',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1A1A2E),
            brightness: Brightness.light,
          ),
        ),
        home: const MainShell(),
      ),
    );
  }
}

class StateProvider extends InheritedNotifier<AppState> {
  const StateProvider({super.key, required AppState state, required super.child})
      : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<StateProvider>()!.notifier!;
}

// ════════════════════════════════════════════════════════════════
//  MAIN SHELL
// ════════════════════════════════════════════════════════════════

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final state = StateProvider.of(context);
    final pages = [const HomeTab(), const DetailTab(), const CartTab()];

    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F7),
      body: IndexedStack(index: state.currentTab, children: pages),
      bottomNavigationBar: _BottomNav(
        currentIndex: state.currentTab,
        cartCount: state.cartCount,
        onTap: state.setTab,
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final int cartCount;
  final void Function(int) onTap;

  const _BottomNav({
    required this.currentIndex,
    required this.cartCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, -4))
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(icon: Icons.storefront_rounded, label: 'Tienda', isActive: currentIndex == 0, onTap: () => onTap(0)),
              _NavItem(icon: Icons.info_outline_rounded, label: 'Detalle', isActive: currentIndex == 1, onTap: () => onTap(1)),
              _NavItem(icon: Icons.shopping_cart_outlined, label: 'Carrito', isActive: currentIndex == 2, badge: cartCount, onTap: () => onTap(2)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final int badge;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    this.badge = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFFF6B35) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, size: 22, color: isActive ? Colors.white : const Color(0xFFBBBBBB)),
                if (badge > 0)
                  Positioned(
                    top: -5,
                    right: -5,
                    child: Container(
                      width: 15,
                      height: 15,
                      decoration: const BoxDecoration(color: Color(0xFF1A1A2E), shape: BoxShape.circle),
                      child: Center(
                        child: Text(badge.toString(),
                            style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
              ],
            ),
            if (isActive) ...[
              const SizedBox(width: 6),
              Text(label,
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
            ]
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════
//  HOME TAB
// ════════════════════════════════════════════════════════════════

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String _selectedCategory = 'Todos';
  final List<String> categories = [
    'Todos', 'Laptops', 'Smartphones', 'Audio', 'Tablets', 'Componentes', 'Wearables'
  ];

  List<Product> productsByCategory(String cat) {
    if (cat == 'Todos') return products;
    return products.where((p) => p.category == cat).toList();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildTopBar()),
        SliverToBoxAdapter(child: _buildSearchBar()),
        SliverToBoxAdapter(child: _buildHeroBanner()),
        SliverToBoxAdapter(child: _buildCategoryBanners()),
        SliverToBoxAdapter(child: _buildDealsHeader()),
        SliverToBoxAdapter(child: _buildCategoryFilter()),
        SliverToBoxAdapter(child: _buildProductGrid()),
        SliverToBoxAdapter(child: _buildDeliveryBanner()),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  Widget _buildTopBar() {
    return Container(
      color: const Color(0xFF1A1A2E),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 16,
        right: 16,
        bottom: 10,
      ),
      child: Row(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6B35),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.bolt, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 8),
              const Text(
                'TECHX',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const Spacer(),
          Stack(
            clipBehavior: Clip.none,
            children: [
              GestureDetector(
                onTap: () => StateProvider.of(context).setTab(2),
                child: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 26),
              ),
              Builder(builder: (ctx) {
                final count = StateProvider.of(ctx).cartCount;
                if (count == 0) return const SizedBox.shrink();
                return Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(color: Color(0xFFFF6B35), shape: BoxShape.circle),
                    child: Center(
                      child: Text(count.toString(),
                          style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                    ),
                  ),
                );
              }),
            ],
          ),
          const SizedBox(width: 14),
          const Icon(Icons.person_outline, color: Colors.white, size: 26),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: const Color(0xFF1A1A2E),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const SizedBox(width: 12),
            const Icon(Icons.search, color: Color(0xFFAAAAAA), size: 20),
            const SizedBox(width: 8),
            const Expanded(
              child: Text('Buscar productos...', style: TextStyle(color: Color(0xFFCCCCCC), fontSize: 14)),
            ),
            Container(
              height: 44,
              width: 44,
              decoration: const BoxDecoration(
                color: Color(0xFFFF6B35),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: const Icon(Icons.search, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
    final featured = products.firstWhere((p) => p.isFeatured, orElse: () => products.first);
    final discount = (((featured.oldPrice - featured.price) / featured.oldPrice) * 100).round();

    return GestureDetector(
      onTap: () => StateProvider.of(context).selectProduct(featured),
      child: Container(
        margin: const EdgeInsets.all(12),
        height: 190,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 4))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: 170,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        featured.accentColor.withOpacity(0.12),
                        featured.accentColor.withOpacity(0.04),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Center(
                    child: _ProductImage(product: featured, size: 150),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                left: 160,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF6B35).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '✨ DESTACADO',
                          style: TextStyle(
                            color: const Color(0xFFFF6B35),
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        featured.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF1A1A2E),
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            '\$${featured.price.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFFFF6B35),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '\$${featured.oldPrice.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFFBBBBBB),
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _CountdownTimer(),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                StateProvider.of(context).addToCart(featured);
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                  content: Text('${featured.name} añadido'),
                                  backgroundColor: const Color(0xFF1A1A2E),
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  duration: const Duration(seconds: 2),
                                ));
                              },
                              child: Container(
                                height: 30,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A1A2E),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Center(
                                  child: Text('AÑADIR',
                                      style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800)),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => StateProvider.of(context).selectProduct(featured),
                              child: Container(
                                height: 30,
                                decoration: BoxDecoration(
                                  border: Border.all(color: const Color(0xFF1A1A2E)),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Center(
                                  child: Text('DETALLES',
                                      style: TextStyle(color: Color(0xFF1A1A2E), fontSize: 10, fontWeight: FontWeight.w700)),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B35),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '-$discount%',
                    style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryBanners() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Row(
        children: categoryBanners.map((cat) {
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedCategory = cat['label'].toString().split('\n').first),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                height: 90,
                decoration: BoxDecoration(
                  color: Color(cat['color'] as int),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 8, offset: const Offset(0, 3))],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: -8,
                      right: -4,
                      child: Text(cat['emoji'] as String, style: const TextStyle(fontSize: 44)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        cat['label'] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDealsHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(width: 4, height: 22, decoration: BoxDecoration(color: const Color(0xFFFF6B35), borderRadius: BorderRadius.circular(2))),
              const SizedBox(width: 8),
              const Text('Todos los Productos', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF1A1A2E))),
            ],
          ),
          Text('${productsByCategory(_selectedCategory).length} items', style: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 38,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isActive = cat == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFFFF6B35) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isActive ? const Color(0xFFFF6B35) : const Color(0xFFE0E0E0)),
                boxShadow: isActive
                    ? [BoxShadow(color: const Color(0xFFFF6B35).withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 2))]
                    : [],
              ),
              child: Text(
                cat,
                style: TextStyle(
                  color: isActive ? Colors.white : const Color(0xFF666666),
                  fontSize: 13,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductGrid() {
    final list = productsByCategory(_selectedCategory);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: list.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.68,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemBuilder: (context, index) => _ProductCard(product: list[index]),
      ),
    );
  }

  Widget _buildDeliveryBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 20, 12, 0),
      height: 90,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6B35), Color(0xFFFF8C5A)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const SizedBox(width: 20),
          const Icon(Icons.local_shipping_outlined, color: Colors.white, size: 40),
          const SizedBox(width: 14),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Envío Rápido',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900),
              ),
              Text(
                'En menos de 72 horas a todo el país',
                style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════
//  COUNTDOWN TIMER WIDGET
// ════════════════════════════════════════════════════════════════

class _CountdownTimer extends StatefulWidget {
  @override
  State<_CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<_CountdownTimer> {
  late Timer _timer;
  int _secondsLeft = 11 * 3600 + 32 * 60 + 30;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft > 0) setState(() => _secondsLeft--);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String _pad(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final h = _secondsLeft ~/ 3600;
    final m = (_secondsLeft % 3600) ~/ 60;
    final s = _secondsLeft % 60;

    return Row(
      children: [
        const Icon(Icons.timer_outlined, size: 12, color: Color(0xFF888888)),
        const SizedBox(width: 4),
        _timeBox(_pad(h)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 2),
          child: Text(':', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Color(0xFF1A1A2E))),
        ),
        _timeBox(_pad(m)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 2),
          child: Text(':', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Color(0xFF1A1A2E))),
        ),
        _timeBox(_pad(s)),
      ],
    );
  }

  Widget _timeBox(String val) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(val, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800, fontFeatures: [FontFeature.tabularFigures()])),
    );
  }
}

// ════════════════════════════════════════════════════════════════
//  PRODUCT CARD
// ════════════════════════════════════════════════════════════════

class _ProductCard extends StatelessWidget {
  final Product product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final state = StateProvider.of(context);
    final inWishlist = state.isInWishlist(product.id);
    final discount = (((product.oldPrice - product.price) / product.oldPrice) * 100).round();

    return GestureDetector(
      onTap: () => state.selectProduct(product),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: product.accentColor.withOpacity(0.07),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: _ProductImage(product: product, size: 95),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF6B35),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text('-$discount%',
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w900)),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () => state.toggleWishlist(product.id),
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)],
                        ),
                        child: Icon(
                          inWishlist ? Icons.favorite : Icons.favorite_border,
                          size: 15,
                          color: inWishlist ? Colors.red : const Color(0xFFCCCCCC),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.brand.toUpperCase(),
                    style: TextStyle(
                      color: product.accentColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product.name,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 11, color: Color(0xFFF9C80E)),
                      const SizedBox(width: 2),
                      Text(product.rating.toString(),
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF666666))),
                      const SizedBox(width: 3),
                      Text('(${_formatReviews(product.reviews)})',
                          style: const TextStyle(fontSize: 10, color: Color(0xFFAAAAAA))),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '\$${product.price.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFFFF6B35),
                            ),
                          ),
                          Text(
                            '\$${product.oldPrice.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xFFBBBBBB),
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          state.addToCart(product);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('${product.name} añadido al carrito'),
                            backgroundColor: const Color(0xFF1A1A2E),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            duration: const Duration(seconds: 2),
                          ));
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A2E),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.add_shopping_cart, color: Colors.white, size: 15),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatReviews(int r) {
    if (r >= 1000) return '${(r / 1000).toStringAsFixed(1)}k';
    return r.toString();
  }
}

// ════════════════════════════════════════════════════════════════
//  DETAIL TAB
// ════════════════════════════════════════════════════════════════

class DetailTab extends StatefulWidget {
  const DetailTab({super.key});

  @override
  State<DetailTab> createState() => _DetailTabState();
}

class _DetailTabState extends State<DetailTab> {
  int _selectedSize = 42;
  final sizes = [39, 40, 41, 42, 43, 44, 45];

  @override
  Widget build(BuildContext context) {
    final state = StateProvider.of(context);
    final product = state.selectedProduct;

    if (product == null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF2F3F7),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E).withOpacity(0.06),
                  shape: BoxShape.circle,
                ),
                child: const Center(child: Text('🔍', style: TextStyle(fontSize: 40))),
              ),
              const SizedBox(height: 20),
              const Text('Selecciona un producto',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
              const SizedBox(height: 8),
              const Text('Toca un producto en la tienda\npara ver sus detalles',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14)),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                onPressed: () => state.setTab(0),
                icon: const Icon(Icons.storefront_rounded, size: 18),
                label: const Text('Ir a la Tienda'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B35),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final discount = (((product.oldPrice - product.price) / product.oldPrice) * 100).round();
    final inWishlist = state.isInWishlist(product.id);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F7),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 320,
              color: Colors.white,
              child: Stack(
                children: [
                  Center(
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.85, end: 1.0),
                      duration: const Duration(milliseconds: 450),
                      curve: Curves.elasticOut,
                      builder: (context, value, child) => Transform.scale(
                        scale: value,
                        child: _ProductImage(product: product, size: 230),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _iconButton(Icons.arrow_back_ios_new, () => state.setTab(0)),
                            _iconButton(
                              inWishlist ? Icons.favorite : Icons.favorite_border,
                              () => state.toggleWishlist(product.id),
                              color: inWishlist ? Colors.red : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 50,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF6B35),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text('-$discount% OFF',
                          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900)),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 3))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.brand.toUpperCase(),
                              style: TextStyle(color: product.accentColor, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.5),
                            ),
                            const SizedBox(height: 4),
                            Text(product.name,
                                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFF1A1A2E), letterSpacing: -0.3)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('\$${product.price.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFFFF6B35))),
                          Text('\$${product.oldPrice.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 13, color: Color(0xFFBBBBBB), decoration: TextDecoration.lineThrough)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      ...List.generate(5, (i) => Icon(
                        i < product.rating.round() ? Icons.star : Icons.star_border,
                        size: 16,
                        color: const Color(0xFFF9C80E),
                      )),
                      const SizedBox(width: 6),
                      Text('${product.rating} (${product.reviews} reseñas)',
                          style: const TextStyle(color: Color(0xFF888888), fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(height: 1, color: const Color(0xFFF0F0F0)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _infoChip(Icons.category_outlined, product.category, product.accentColor),
                      const SizedBox(width: 8),
                      _infoChip(Icons.local_shipping_outlined, 'Envío gratis', const Color(0xFF00C9A7)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Descripción', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                  const SizedBox(height: 8),
                  Text(product.description,
                      style: const TextStyle(color: Color(0xFF666666), fontSize: 14, height: 1.6)),
                  const SizedBox(height: 20),
                  const Text('Selecciona tu talla', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 42,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: sizes.length,
                      itemBuilder: (context, index) {
                        final size = sizes[index];
                        final isSelected = size == _selectedSize;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedSize = size),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(right: 10),
                            width: 50,
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFF1A1A2E) : const Color(0xFFF2F3F7),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: isSelected ? const Color(0xFF1A1A2E) : Colors.transparent),
                            ),
                            child: Center(
                              child: Text(size.toString(),
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : const Color(0xFF555555),
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  )),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => state.toggleWishlist(product.id),
                        child: Container(
                          width: 50,
                          height: 52,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2F3F7),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            inWishlist ? Icons.favorite : Icons.favorite_border,
                            color: inWishlist ? Colors.red : const Color(0xFF888888),
                            size: 22,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            state.addToCart(product);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Row(children: [
                                Text(product.emoji),
                                const SizedBox(width: 8),
                                Text('${product.name} añadido al carrito!'),
                              ]),
                              backgroundColor: const Color(0xFF1A1A2E),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ));
                          },
                          icon: const Icon(Icons.shopping_cart_outlined, size: 20),
                          label: const Text('Añadir al Carrito',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.3)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF6B35),
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 52),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _iconButton(IconData icon, VoidCallback onTap, {Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8)],
        ),
        child: Icon(icon, size: 18, color: color ?? const Color(0xFF1A1A2E)),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════
//  CART TAB
// ════════════════════════════════════════════════════════════════

class CartTab extends StatelessWidget {
  const CartTab({super.key});

  @override
  Widget build(BuildContext context) {
    final state = StateProvider.of(context);
    final cart = state.cart;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F7),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              color: const Color(0xFF1A1A2E),
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 12,
                left: 20,
                right: 20,
                bottom: 16,
              ),
              child: Row(
                children: [
                  const Text('Mi Carrito',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
                  const SizedBox(width: 10),
                  if (cart.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF6B35),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text('${state.cartCount}',
                          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
                    ),
                  const Spacer(),
                  if (cart.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        for (final item in List.from(cart)) {
                          state.removeFromCart(item.product.id);
                        }
                      },
                      child: const Text('Vaciar', style: TextStyle(color: Color(0xFFFF6B35), fontWeight: FontWeight.w600)),
                    ),
                ],
              ),
            ),
          ),
          if (cart.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A2E).withOpacity(0.06),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text('🛍️', style: TextStyle(fontSize: 48))),
                    ),
                    const SizedBox(height: 20),
                    const Text('Tu carrito está vacío',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                    const SizedBox(height: 8),
                    const Text('Explora la tienda y añade\nalgunos productos increíbles',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14)),
                    const SizedBox(height: 28),
                    ElevatedButton.icon(
                      onPressed: () => state.setTab(0),
                      icon: const Icon(Icons.storefront_rounded, size: 18),
                      label: const Text('Ir a la Tienda',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6B35),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _CartItemCard(item: cart[index]),
                  childCount: cart.length,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(width: 4, height: 18, decoration: BoxDecoration(color: const Color(0xFFFF6B35), borderRadius: BorderRadius.circular(2))),
                          const SizedBox(width: 8),
                          const Text('Resumen del Pedido',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _SummaryRow(label: 'Subtotal', value: '\$${state.cartTotal.toStringAsFixed(2)}'),
                      const SizedBox(height: 10),
                      _SummaryRow(label: 'Envío', value: state.cartTotal > 200 ? '🎉 Gratis' : '\$9.99'),
                      const SizedBox(height: 10),
                      _SummaryRow(label: 'Impuestos (10%)', value: '\$${(state.cartTotal * 0.10).toStringAsFixed(2)}'),
                      const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider(color: Color(0xFFF0F0F0))),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF1A1A2E))),
                          Text(
                            '\$${(state.cartTotal * 1.10 + (state.cartTotal > 200 ? 0 : 9.99)).toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFFFF6B35)),
                          ),
                        ],
                      ),
                      if (state.cartTotal < 200) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00C9A7).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFF00C9A7).withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.local_shipping_outlined, size: 16, color: Color(0xFF00C9A7)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Añade \$${(200 - state.cartTotal).toStringAsFixed(2)} más para envío gratis',
                                  style: const TextStyle(color: Color(0xFF00C9A7), fontSize: 12, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 32),
                child: ElevatedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 70,
                              height: 70,
                              decoration: const BoxDecoration(color: Color(0xFFE8F5E9), shape: BoxShape.circle),
                              child: const Center(child: Text('✅', style: TextStyle(fontSize: 36))),
                            ),
                            const SizedBox(height: 16),
                            const Text('¡Pedido Realizado!',
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                            const SizedBox(height: 8),
                            const Text(
                              'Tu pedido ha sido procesado correctamente. ¡Gracias por tu compra!',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFF888888), fontSize: 14),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {
                                for (final item in List.from(cart)) {
                                  state.removeFromCart(item.product.id);
                                }
                                Navigator.pop(ctx);
                                state.setTab(0);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF6B35),
                                foregroundColor: Colors.white,
                                minimumSize: const Size(double.infinity, 44),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                elevation: 0,
                              ),
                              child: const Text('Continuar comprando'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.lock_outline, size: 18),
                  label: const Text('Proceder al Pago',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.3)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A1A2E),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 54),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartItem item;
  const _CartItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final state = StateProvider.of(context);
    final product = item.product;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: product.accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: _ProductImage(product: product, size: 76),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.brand,
                    style: TextStyle(color: product.accentColor, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1)),
                Text(product.name,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF1A1A2E))),
                const SizedBox(height: 4),
                Text('\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Color(0xFFFF6B35))),
              ],
            ),
          ),
          Column(
            children: [
              GestureDetector(
                onTap: () => state.removeFromCart(product.id),
                child: const Icon(Icons.delete_outline, color: Color(0xFFDDDDDD), size: 20),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F3F7),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => state.updateQuantity(product.id, -1),
                      child: Container(
                        width: 30,
                        height: 30,
                        child: const Icon(Icons.remove, size: 14, color: Color(0xFF555555)),
                      ),
                    ),
                    Text(item.quantity.toString(),
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF1A1A2E))),
                    GestureDetector(
                      onTap: () => state.updateQuantity(product.id, 1),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A2E),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.add, size: 14, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF888888), fontSize: 14)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF1A1A2E))),
      ],
    );
  }
}