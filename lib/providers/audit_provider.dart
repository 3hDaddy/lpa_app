import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/audit_task.dart';

class AuditListNotifier extends StateNotifier<List<AuditTask>> {
  AuditListNotifier() : super([]) {
    // Initialize with dummy data
    state = [
      AuditTask(
        id: '1',
        title: '용접 공정 심사 (L1)',
        subtitle: '오늘 예정됨',
        status: '대기 중', // Pending
      ),
      AuditTask(
        id: '2',
        title: '조립 조명 안전 점검 (L2)',
        subtitle: '내일 마감',
        status: '예정됨', // Upcoming
      ),
      AuditTask(
        id: '3',
        title: '도장 공정 5S 점검 (L1)',
        subtitle: '1일 지연됨',
        status: '기한 초과', // Overdue
      ),
    ];
  }

  void completeAudit(String id) {
    state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(status: '완료됨') // Completed
        else
          task
    ];
  }
}

final auditListProvider = StateNotifierProvider<AuditListNotifier, List<AuditTask>>((ref) {
  return AuditListNotifier();
});
