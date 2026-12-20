import 'package:flutter/material.dart';
void main() {
  runApp(const SmallShopOrderManagerApp());
}
/// Small Shop Order Manager — an unpublished portfolio app for a small
/// Pakistani shop: product stock, customer orders, order status, low-stock
/// alerts and daily sales total. Sample data, in-memory state, no backend.
class SmallShopOrderManagerApp extends StatefulWidget {
  const SmallShopOrderManagerApp({super.key});
  @override
  State<SmallShopOrderManagerApp> createState() => _SmallShopOrderManagerAppState();
}
class _SmallShopOrderManagerAppState extends State<SmallShopOrderManagerApp> {
  ThemeMode _themeMode = ThemeMode.system;
  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp( title: 'Small Shop Order Manager',
      debugShowCheckedModeBanner: false, themeMode: _themeMode,
      theme: ThemeData( useMaterial3: true,
        colorScheme: ColorScheme.fromSeed( seedColor: Colors.brown,
          brightness: Brightness.light,
        ),
      ), darkTheme: ThemeData(
        useMaterial3: true, colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown, brightness: Brightness.dark,
        ),
      ), home: ShopHomePage(onToggleTheme: _toggleTheme),
    );
  }
}
class Product {
  Product({
    required this.name, required this.unit,
    required this.price, required this.stock,
  });
  final String name;
  final String unit;
  final double price; // PKR per unit
  int stock;
  bool get isLowStock => stock <= 5;
}
class ShopOrder {
  ShopOrder({
    required this.id, required this.customer,
    required this.phone, required this.productName,
    required this.quantity, required this.unitPrice,
    required this.status, required this.paymentMethod,
    required this.placedAt, required this.note,
  });
  final int id;
  String customer;
  String phone;
  String productName;
  int quantity;
  double unitPrice;
  String status; // New, Preparing, Delivered, Cancelled
  String paymentMethod; // Cash, JazzCash, EasyPaisa, Udhaar (credit)
  DateTime placedAt;
  String note;
  double get total => quantity * unitPrice;
}
const List<String> kStatuses = <String>[
  'New', 'Preparing',
  'Delivered', 'Cancelled',
];
const List<String> kPaymentMethods = <String>[
  'Cash', 'JazzCash',
  'EasyPaisa', 'Udhaar (credit)',
];
String formatPkr(double amount) {
  final rounded = amount.round();
  final digits = rounded.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return 'PKR ${rounded < 0 ? '-' : ''}$buffer';
}
class ShopHomePage extends StatefulWidget {
  const ShopHomePage({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;
  @override
  State<ShopHomePage> createState() => _ShopHomePageState();
}
class _ShopHomePageState extends State<ShopHomePage> {
  final List<Product> _products = <Product>[
    Product(name: 'Atta (flour) 10 kg', unit: 'bag', price: 1450, stock: 22),
    Product(name: 'Basmati rice 5 kg', unit: 'bag', price: 2100, stock: 14),
    Product(name: 'Cooking oil 1 litre', unit: 'bottle', price: 560, stock: 4),
    Product(name: 'Sugar 1 kg', unit: 'packet', price: 165, stock: 40),
    Product(name: 'Tea leaves 400 g', unit: 'packet', price: 620, stock: 3),
    Product(name: 'Milk 1 litre', unit: 'pack', price: 220, stock: 18),
    Product(name: 'Eggs (dozen)', unit: 'tray', price: 360, stock: 9),
    Product(name: 'Soap bar', unit: 'piece', price: 120, stock: 35),
  ];
  final List<ShopOrder> _orders = <ShopOrder>[
    ShopOrder( id: 1,
      customer: 'Muhammad Ramzan', phone: '0320-1234567',
      productName: 'Atta (flour) 10 kg', quantity: 2,
      unitPrice: 1450, status: 'Delivered',
      paymentMethod: 'Cash', placedAt: DateTime.now().subtract(const Duration(hours: 5)),
      note: 'Home delivery near Satellite Town.',
    ), ShopOrder(
      id: 2, customer: 'Shazia Bibi',
      phone: '0333-7654321', productName: 'Cooking oil 1 litre',
      quantity: 3, unitPrice: 560,
      status: 'Preparing', paymentMethod: 'EasyPaisa',
      placedAt: DateTime.now().subtract(const Duration(hours: 2)),
      note: 'WhatsApp order, will collect from shop.',
    ), ShopOrder(
      id: 3, customer: 'Haji Abdul Rehman',
      phone: '0300-9876543', productName: 'Basmati rice 5 kg',
      quantity: 4, unitPrice: 2100,
      status: 'New', paymentMethod: 'Udhaar (credit)',
      placedAt: DateTime.now().subtract(const Duration(minutes: 40)),
      note: 'Monthly ration, payment at month end.',
    ), ShopOrder(
      id: 4, customer: 'Nadia Aslam',
      phone: '0345-5551234', productName: 'Tea leaves 400 g',
      quantity: 2, unitPrice: 620,
      status: 'Delivered', paymentMethod: 'JazzCash',
      placedAt: DateTime.now().subtract(const Duration(hours: 7)), note: 'Paid in advance.',
    ), ShopOrder(
      id: 5, customer: 'Imran Shahid',
      phone: '0321-4449876', productName: 'Eggs (dozen)',
      quantity: 5, unitPrice: 360,
      status: 'Preparing', paymentMethod: 'Cash',
      placedAt: DateTime.now().subtract(const Duration(hours: 1)),
      note: 'For a small hotel order, pack carefully.',
    ), ShopOrder(
      id: 6, customer: 'Khalid Mehmood',
      phone: '0301-2223344', productName: 'Sugar 1 kg',
      quantity: 10, unitPrice: 165,
      status: 'Cancelled', paymentMethod: 'Cash',
      placedAt: DateTime.now().subtract(const Duration(hours: 9)),
      note: 'Customer cancelled by phone, stock restored.',
    ),
  ];
  String _searchQuery = '';
  String _filter = 'All';
  int _nextId = 7;
  Product? _productByName(String name) {
    for (final product in _products) {
      if (product.name == name) {
        return product;
      }
    }
    return null;
  }
  List<ShopOrder> get _filteredOrders {
    final query = _searchQuery.trim().toLowerCase();
    final result = _orders.where((order) {
      final matchesFilter = _filter == 'All' || order.status == _filter;
      final matchesSearch = query.isEmpty || order.customer.toLowerCase().contains(query) ||
          order.productName.toLowerCase().contains(query) || order.phone.contains(query);
      return matchesFilter && matchesSearch;
    }).toList();
    result.sort((a, b) => b.placedAt.compareTo(a.placedAt));
    return result;
  }
  int get _pendingCount => _orders
      .where((order) => order.status == 'New' || order.status == 'Preparing')
      .length;
  int get _lowStockCount =>
      _products.where((product) => product.isLowStock).length;
  double get _salesTotal => _orders
      .where((order) => order.status == 'Delivered')
      .fold(0, (sum, order) => sum + order.total);
  Color _statusColor(BuildContext context, String status) {
    final scheme = Theme.of(context).colorScheme;
    switch (status) {
      case 'Delivered': return Colors.green;
      case 'Preparing': return Colors.orange;
      case 'Cancelled': return scheme.error;
      default: return scheme.primary;
    }
  }
  String? _nextStatus(String status) {
    switch (status) {
      case 'New': return 'Preparing';
      case 'Preparing': return 'Delivered';
      default: return null;
    }
  }
  void _changeStatus(ShopOrder order, String newStatus) {
    setState(() {
      final product = _productByName(order.productName);
      if (newStatus == 'Cancelled' && order.status != 'Cancelled') {
        // Cancelling returns the reserved stock to the shelf.
        product?.stock += order.quantity;
      }
      order.status = newStatus;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order for ${order.customer} is $newStatus')),
    );
  }
  Future<void> _confirmDelete(ShopOrder order) async {
    final confirmed = await showDialog<bool>( context: context,
      builder: (dialogContext) => AlertDialog( title: const Text('Delete order?'),
        content: Text( 'Remove the order from ${order.customer} '
          '(${order.quantity} x ${order.productName})? '
          'Stock will be restored if the order was not cancelled.',
        ), actions: [
          TextButton( onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ), FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true), child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      setState(() {
        if (order.status != 'Cancelled') {
          _productByName(order.productName)?.stock += order.quantity;
        }
        _orders.removeWhere((entry) => entry.id == order.id);
      });
    }
  }
  void _showDetails(ShopOrder order) {
    final next = _nextStatus(order.status);
    showModalBottomSheet<void>( context: context,
      showDragHandle: true, builder: (sheetContext) {
        return Padding( padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column( mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row( children: [
                  const Icon(Icons.shopping_bag, size: 32), const SizedBox(width: 12),
                  Expanded( child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text( order.customer,
                          style: Theme.of(sheetContext).textTheme.titleLarge,
                        ), Text(order.phone),
                      ],
                    ),
                  ), Chip(
                    label: Text(order.status), backgroundColor:
                        _statusColor(sheetContext, order.status)
                            .withValues(alpha: 0.15),
                  ),
                ],
              ), const SizedBox(height: 16),
              _detailRow(sheetContext, Icons.inventory_2, 'Product', order.productName),
              _detailRow(sheetContext, Icons.numbers, 'Quantity',
                  '${order.quantity} x ${formatPkr(order.unitPrice)}'),
              _detailRow(sheetContext, Icons.payments, 'Total', formatPkr(order.total)),
              _detailRow(sheetContext, Icons.account_balance_wallet,
                  'Payment', order.paymentMethod), _detailRow(
                  sheetContext, Icons.notes, 'Note', order.note), const SizedBox(height: 20),
              Wrap( spacing: 8,
                runSpacing: 8, children: [
                  if (next != null)
                    FilledButton.icon( onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _changeStatus(order, next);
                      }, icon: const Icon(Icons.arrow_forward),
                      label: Text('Mark $next'),
                    ), if (order.status != 'Cancelled' &&
                      order.status != 'Delivered')
                    OutlinedButton.icon( onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _changeStatus(order, 'Cancelled');
                      }, icon: const Icon(Icons.cancel_outlined),
                      label: const Text('Cancel order'),
                    ), OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _openEditor(order);
                    }, icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ), OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _confirmDelete(order);
                    }, icon: const Icon(Icons.delete_outline),
                    label: const Text('Delete'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
  Widget _detailRow(
      BuildContext context, IconData icon, String label, String value) {
    return Padding( padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row( crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20), const SizedBox(width: 12),
          SizedBox( width: 90,
            child: Text( label,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ), Expanded(child: Text(value)),
        ],
      ),
    );
  }
  Future<void> _openEditor([ShopOrder? existing]) async {
    final formKey = GlobalKey<FormState>();
    final customerController = TextEditingController(text: existing?.customer ?? '');
    final phoneController = TextEditingController(text: existing?.phone ?? '');
    final quantityController = TextEditingController(text: '${existing?.quantity ?? 1}');
    final noteController = TextEditingController(text: existing?.note ?? '');
    var productName = existing?.productName ?? _products.first.name;
    var paymentMethod = existing?.paymentMethod ?? kPaymentMethods.first;
    int availableFor(String name) {
      final product = _productByName(name);
      if (product == null) {
        return 0;
      }
      // When editing, the order's current quantity is already reserved,
      // so it counts as available for this order.
      if (existing != null && existing.productName == name &&
          existing.status != 'Cancelled') {
        return product.stock + existing.quantity;
      }
      return product.stock;
    }
    final saved = await showDialog<bool>( context: context,
      builder: (dialogContext) {
        return StatefulBuilder( builder: (context, setDialogState) {
            final selected = _productByName(productName);
            return AlertDialog( title: Text(existing == null ? 'New order' : 'Edit order'),
              content: SingleChildScrollView( child: Form(
                  key: formKey, child: Column(
                    mainAxisSize: MainAxisSize.min, children: [
                      TextFormField( controller: customerController,
                        decoration: const InputDecoration( labelText: 'Customer name',
                        ), validator: (value) =>
                            value == null || value.trim().isEmpty
                                ? 'Customer name is required'
                                : null,
                      ), const SizedBox(height: 12),
                      TextFormField( controller: phoneController,
                        keyboardType: TextInputType.phone, decoration: const InputDecoration(
                          labelText: 'Phone / WhatsApp', hintText: '03xx-xxxxxxx',
                        ), validator: (value) =>
                            value == null || value.trim().length < 10
                                ? 'Enter a valid phone number'
                                : null,
                      ), const SizedBox(height: 12),
                      DropdownButtonFormField<String>( value: productName,
                        decoration: const InputDecoration(labelText: 'Product'),
                        items: _products
                            .map((product) => DropdownMenuItem<String>( value: product.name,
                                  child: Text( '${product.name} '
                                    '(${formatPkr(product.price)})',
                                  ),
                                ))
                            .toList(), onChanged: (value) => setDialogState(
                            () => productName = value ?? productName),
                      ), const SizedBox(height: 8),
                      Align( alignment: Alignment.centerLeft,
                        child: Text( selected == null
                              ? ''
                              : 'Stock available: '
                                  '${availableFor(productName)} '
                                  '${selected.unit}(s)',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ), const SizedBox(height: 12),
                      TextFormField( controller: quantityController,
                        keyboardType: TextInputType.number, decoration:
                            const InputDecoration(labelText: 'Quantity'), validator: (value) {
                          final parsed = int.tryParse(value ?? '');
                          if (parsed == null || parsed < 1) {
                            return 'Enter a quantity of at least 1';
                          }
                          if (parsed > availableFor(productName)) {
                            return 'Only ${availableFor(productName)} '
                                'in stock';
                          }
                          return null;
                        },
                      ), const SizedBox(height: 12),
                      DropdownButtonFormField<String>( value: paymentMethod,
                        decoration: const InputDecoration( labelText: 'Payment method',
                        ), items: kPaymentMethods
                            .map((entry) => DropdownMenuItem<String>( value: entry,
                                  child: Text(entry),
                                ))
                            .toList(), onChanged: (value) => setDialogState(
                            () => paymentMethod = value ?? paymentMethod),
                      ), const SizedBox(height: 12),
                      TextFormField( controller: noteController,
                        maxLines: 2, decoration:
                            const InputDecoration(labelText: 'Note'),
                      ),
                    ],
                  ),
                ),
              ), actions: [
                TextButton( onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ), FilledButton(
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      Navigator.of(dialogContext).pop(true);
                    }
                  }, child: const Text('Save order'),
                ),
              ],
            );
          },
        );
      },
    );
    if (saved != true) {
      return;
    }
    final quantity = int.parse(quantityController.text.trim());
    setState(() {
      if (existing == null) {
        final product = _productByName(productName);
        product?.stock -= quantity;
        _orders.add( ShopOrder(
            id: _nextId++, customer: customerController.text.trim(),
            phone: phoneController.text.trim(), productName: productName,
            quantity: quantity, unitPrice: product?.price ?? 0,
            status: 'New', paymentMethod: paymentMethod,
            placedAt: DateTime.now(), note: noteController.text.trim(),
          ),
        );
      } else {
        // Release the old reservation, then reserve the new one.
        if (existing.status != 'Cancelled') {
          _productByName(existing.productName)?.stock += existing.quantity;
          _productByName(productName)?.stock -= quantity;
        }
        existing.customer = customerController.text.trim();
        existing.phone = phoneController.text.trim();
        existing.productName = productName;
        existing.quantity = quantity;
        existing.unitPrice = _productByName(productName)?.price ?? 0;
        existing.paymentMethod = paymentMethod;
        existing.note = noteController.text.trim();
      }
    });
  }
  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Expanded( child: Card(
        child: Padding( padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column( children: [
              Icon(icon, color: color), const SizedBox(height: 6),
              Text( value,
                style: Theme.of(context).textTheme.titleMedium, textAlign: TextAlign.center,
              ), Text(
                label, style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _stockStrip() {
    final scheme = Theme.of(context).colorScheme;
    return Column( crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row( children: [
            Text( 'Product stock',
              style: Theme.of(context).textTheme.titleSmall,
            ), const SizedBox(width: 8),
            if (_lowStockCount > 0)
              Chip( avatar: const Icon(Icons.warning_amber, size: 16),
                label: Text('$_lowStockCount low stock'), visualDensity: VisualDensity.compact,
                backgroundColor: scheme.errorContainer,
              ),
          ],
        ), const SizedBox(height: 8),
        SingleChildScrollView( scrollDirection: Axis.horizontal,
          child: Row( children: [
              for (final product in _products)
                Padding( padding: const EdgeInsets.only(right: 8),
                  child: Card( color: product.isLowStock
                        ? scheme.errorContainer
                        : scheme.surfaceContainerHighest, child: Padding(
                      padding: const EdgeInsets.all(12), child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text( product.name,
                            style: Theme.of(context).textTheme.labelLarge,
                          ), const SizedBox(height: 4),
                          Text( '${product.stock} ${product.unit}(s) • '
                            '${formatPkr(product.price)}', style:
                                Theme.of(context).textTheme.bodySmall,
                          ), if (product.isLowStock)
                            Text( 'Low stock - reorder soon',
                              style: TextStyle( color: scheme.onErrorContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final visible = _filteredOrders;
    return Scaffold( appBar: AppBar(
        title: const Text('Small Shop Order Manager'), actions: [
          IconButton( tooltip: 'Toggle dark mode',
            onPressed: widget.onToggleTheme, icon: const Icon(Icons.brightness_6),
          ),
        ],
      ), floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openEditor(), icon: const Icon(Icons.add_shopping_cart),
        label: const Text('New order'),
      ), body: Column(
        children: [
          Padding( padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column( crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text( 'Today\'s Shop Orders',
                  style: Theme.of(context).textTheme.headlineSmall,
                ), const SizedBox(height: 4),
                Text( 'Sample orders for a small grocery shop in Sargodha. '
                  'Placing an order reduces stock automatically.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ), const SizedBox(height: 12),
                Row( children: [
                    _statCard('Orders', '${_orders.length}', Icons.receipt_long, scheme.primary),
                    const SizedBox(width: 8), _statCard('Pending', '$_pendingCount',
                        Icons.hourglass_top, Colors.orange), const SizedBox(width: 8),
                    _statCard('Low stock', '$_lowStockCount', Icons.warning_amber, scheme.error),
                    const SizedBox(width: 8), _statCard('Delivered sales', formatPkr(_salesTotal),
                        Icons.payments, Colors.green),
                  ],
                ), const SizedBox(height: 12),
                _stockStrip(), const SizedBox(height: 12),
                SearchBar( hintText: 'Search customer, product or phone',
                  leading: const Icon(Icons.search), onChanged: (value) =>
                      setState(() => _searchQuery = value),
                ), const SizedBox(height: 12),
                SingleChildScrollView( scrollDirection: Axis.horizontal,
                  child: Row( children: [
                      for (final filter in <String>['All', ...kStatuses])
                        Padding( padding: const EdgeInsets.only(right: 8),
                          child: FilterChip( label: Text(filter),
                            selected: _filter == filter, onSelected: (_) =>
                                setState(() => _filter = filter),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ), Expanded(
            child: visible.isEmpty
                ? Center( child: Padding(
                      padding: const EdgeInsets.all(32), child: Column(
                        mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.search_off, size: 56, color: scheme.outline),
                          const SizedBox(height: 12), Text(
                            'No orders found', style:
                                Theme.of(context).textTheme.titleMedium,
                          ), const SizedBox(height: 4),
                          const Text( 'Try a different search or status filter.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder( padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                    itemCount: visible.length, itemBuilder: (context, index) {
                      final order = visible[index];
                      return Card( child: ListTile(
                          leading: CircleAvatar( backgroundColor:
                                _statusColor(context, order.status)
                                    .withValues(alpha: 0.15), child: Icon(
                              Icons.shopping_bag, color: _statusColor(context, order.status),
                            ),
                          ), title: Text(
                            '${order.customer} - ${order.productName}',
                          ), subtitle: Text(
                            '${order.quantity} x '
                            '${formatPkr(order.unitPrice)} = '
                            '${formatPkr(order.total)}\n'
                            '${order.phone} • ${order.paymentMethod}',
                          ), isThreeLine: true,
                          trailing: Chip( label: Text(order.status),
                            visualDensity: VisualDensity.compact,
                          ), onTap: () => _showDetails(order),
                          onLongPress: () => _confirmDelete(order),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
