import 'package:face/features/attendance/providers/attendance_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class AttendanceRecordsList extends ConsumerWidget {
  const AttendanceRecordsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordsState = ref.watch(attendanceControllerProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: recordsState.when(
          data: (records) {
            if (records.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Text('Chưa có bản ghi chấm công.'),
              );
            }

            final formatter = DateFormat('dd/MM/yyyy HH:mm:ss');

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: records.length,
              separatorBuilder: (_, __) => const Divider(height: 14),
              itemBuilder: (context, index) {
                final record = records[index];
                final lat = record.checkInLatitude;
                final lon = record.checkInLongitude;
                final gpsLine = (lat != null && lon != null)
                    ? '\nGPS: ${lat.toStringAsFixed(5)}, ${lon.toStringAsFixed(5)}'
                    : '';

                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.verified_user),
                  title: Text(record.userName),
                  subtitle: Text(
                    'Thời gian: ${formatter.format(record.capturedAt)}\n'
                    'Độ tương đồng: '
                    '${(record.similarity * 100).toStringAsFixed(2)}%'
                    '$gpsLine',
                  ),
                );
              },
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, stackTrace) {
            return Text('Không tải được lịch sử chấm công: $error');
          },
        ),
      ),
    );
  }
}
