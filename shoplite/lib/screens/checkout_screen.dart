// Лаборатори 5 — Даалгавар D3. Захиалгын форм.
// Key-үүдийг (checkout-name, checkout-phone,
// checkout-address, checkout-submit) өөрчлөхгүй — тест тэдгээрээр хайна.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/validators.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/orders_provider.dart';

/// /checkout — захиалгын форм (нэвтэрсэн хэрэглэгчид).
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  // Нэрийг нэвтэрсэн хэрэглэгчийн бүтэн нэрээр урьдчилан бөглөнө.
  late final _name = TextEditingController(text: context.read<AuthProvider>().user?.fullName ?? '');
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _note = TextEditingController(); // Бонус B1
  DeliveryMethod _delivery = DeliveryMethod.standard;
  bool _submitting = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    // await-ийн өмнө context-оос хэрэгтэй бүхнийг авна (await-ийн дараа context ашиглахгүй).
    final cart = context.read<CartProvider>();
    final orders = context.read<OrdersProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);

    setState(() => _submitting = true);
    try {
      final order = await orders.place(Order.fromCart(
        cart.items,
        customerName: _name.text,
        phone: _phone.text,
        address: _address.text,
        delivery: _delivery,
        note: _note.text,
      ));
      cart.clear();
      messenger.showSnackBar(SnackBar(content: Text('Захиалга #${order.id} амжилттай')));
      router.go('/orders');
    } on Exception {
      // Хадгалж чадаагүй бол сагс хэвээр; товчийг дахин идэвхжүүлнэ.
      messenger.showSnackBar(const SnackBar(content: Text('Захиалга хадгалж чадсангүй. Дахин оролдоно уу.')));
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final itemsTotal = cart.totalPrice;
    final theme = Theme.of(context);

    if (cart.isEmpty && !_submitting) {
      return Scaffold(
        appBar: AppBar(title: const Text('Захиалах')),
        body: const Center(child: Text('Сагс хоосон байна')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        // Нэвтэрсний дараа go('/checkout')-оор ирвэл буцах дэлгэц байхгүй — сагс руу буцаана.
        leading: context.canPop() ? null : BackButton(onPressed: () => context.go('/cart')),
        title: const Text('Захиалах'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              key: const Key('checkout-name'),
              controller: _name,
              decoration: const InputDecoration(labelText: 'Нэр', border: OutlineInputBorder()),
              textInputAction: TextInputAction.next,
              validator: validateName,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('checkout-phone'),
              controller: _phone,
              decoration: const InputDecoration(
                labelText: 'Утас',
                hintText: '99112233',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(8)],
              textInputAction: TextInputAction.next,
              validator: validatePhone,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('checkout-address'),
              controller: _address,
              decoration: const InputDecoration(
                labelText: 'Хүргэлтийн хаяг',
                hintText: 'Дүүрэг, хороо, байр, тоот',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
              validator: validateAddress,
            ),
            const SizedBox(height: 12),
            // Бонус B1: заавал биш тул validator байхгүй.
            TextFormField(
              key: const Key('checkout-note'),
              controller: _note,
              decoration: const InputDecoration(
                labelText: 'Тэмдэглэл (заавал биш)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Text('Хүргэлт', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<DeliveryMethod>(
              segments: [
                for (final d in DeliveryMethod.values) ButtonSegment(value: d, label: Text(d.label)),
              ],
              selected: {_delivery},
              onSelectionChanged: (s) => setState(() => _delivery = s.first),
            ),
            const SizedBox(height: 24),
            _SummaryRow(label: 'Бараа (${cart.totalQuantity})', value: itemsTotal.asPrice),
            _SummaryRow(label: 'Хүргэлт', value: _delivery.fee.asPrice),
            const Divider(),
            _SummaryRow(
              label: 'Нийт',
              value: (itemsTotal + _delivery.fee).asPrice,
              bold: true,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            key: const Key('checkout-submit'),
            onPressed: _submitting ? null : _submit,
            child: const Text('Захиалга батлах'),
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value, this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = bold ? Theme.of(context).textTheme.titleMedium : null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }
}
