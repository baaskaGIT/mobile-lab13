// Лаборатори 4 — Бонус B2. Эхний ачаалалтын үед 6 саарал "хуурамч" карт.

import 'package:flutter/material.dart';

import '../core/catalog_utils.dart';

class SkeletonGrid extends StatefulWidget {
  const SkeletonGrid({super.key, this.count = 6});

  final int count;

  @override
  State<SkeletonGrid> createState() => _SkeletonGridState();
}

class _SkeletonGridState extends State<SkeletonGrid> {
  bool _faded = false;

  @override
  void initState() {
    super.initState();
    // Эхний frame зурсны дараа анивчилтыг эхлүүлнэ.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _faded = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final grey = Theme.of(context).colorScheme.surfaceContainerHighest;

    return AnimatedOpacity(
      opacity: _faded ? 0.4 : 1,
      duration: const Duration(milliseconds: 700),
      // Анимац дуусах бүрт чиглэлээ солино → тасралтгүй анивчина.
      onEnd: () {
        if (mounted) setState(() => _faded = !_faded);
      },
      child: LayoutBuilder(
        builder: (context, constraints) => GridView.builder(
          key: const Key('catalog-skeleton'),
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: gridColumnCount(constraints.maxWidth),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.62,
          ),
          itemCount: widget.count,
          itemBuilder: (context, i) => Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Container(color: grey)),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 12, width: double.infinity, color: grey),
                      const SizedBox(height: 8),
                      Container(height: 12, width: 60, color: grey),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
