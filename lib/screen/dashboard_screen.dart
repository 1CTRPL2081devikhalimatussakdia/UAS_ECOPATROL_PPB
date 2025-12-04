import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uas_ecopatrol/screen/summary_card.dart';
import '../models/report_model.dart';
import '../services/db_helper.dart';
import 'add_report_screen.dart';

final reportStreamProvider = StreamProvider<List<ReportModel>>((ref) {
  return ref.watch(dbHelperProvider).getAllReports();
});

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportsAsync = ref.watch(reportStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('EcoPatrol'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/add'),
            icon: const Icon(Icons.add),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/settings'),
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: Column(
        children: [
          SummaryCard(),
          Expanded(
            child: reportsAsync.when(
              data: (reports) {
                return ListView.builder(
                  itemCount: reports.length,
                  itemBuilder: (context, index) {
                    final report = reports[index];
                    return ListTile(
                      title: Text(report.title),
                      subtitle: Text('${report.latitude}, ${report.longitude}'),
                      trailing: CircleAvatar(
                        backgroundColor: report.isCompleted ? Colors.green : Colors.red,
                      ),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/detail',
                          arguments: report,
                        );
                      },
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(child: Text('Error: $err')),
            ),
          ),
        ],
      ),
    );
  }
}