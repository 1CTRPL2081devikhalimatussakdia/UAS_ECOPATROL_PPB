import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/report_model.dart';
import 'dashboard_screen.dart';

class SummaryCard extends ConsumerWidget {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportsAsync = ref.watch(reportStreamProvider);

    return reportsAsync.when(
      data: (reports) {
        final total = reports.length;
        final completed = reports.where((r) => r.isCompleted).length;
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text('Total: $total | Selesai: $completed'),
            ),
          ),
        );
      },
      loading: () => const SizedBox(),
      error: (err, _) => const SizedBox(),
    );
  }
}