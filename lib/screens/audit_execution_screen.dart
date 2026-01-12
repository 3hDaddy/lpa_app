import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/audit_provider.dart';

class AuditExecutionScreen extends ConsumerStatefulWidget {
  final String taskId;
  const AuditExecutionScreen({super.key, required this.taskId});

  @override
  ConsumerState<AuditExecutionScreen> createState() => _AuditExecutionScreenState();
}

class _AuditExecutionScreenState extends ConsumerState<AuditExecutionScreen> {
  // Dummy data for checklist items
  final List<Map<String, dynamic>> _checklistItems = [
    {
      'id': 1,
      'question': '작업 표준서가 게시되어 있는가?',
      'status': null, // null, 'pass', 'fail'
      'comment': '',
    },
    {
      'id': 2,
      'question': '작업자가 보호구를 올바르게 착용하고 있는가?',
      'status': null,
      'comment': '',
    },
    {
      'id': 3,
      'question': '설비의 가동 상태가 정상인가?',
      'status': null,
      'comment': '',
    },
    {
      'id': 4,
      'question': '자재가 정해진 위치에 적재되어 있는가?',
      'status': null,
      'comment': '',
    },
    {
      'id': 5,
      'question': '작업 구역의 조도가 충분한가?',
      'status': null,
      'comment': '',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '심사 수행',
          style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _checklistItems.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                return _buildChecklistItem(index);
              },
            ),
          ),
          _buildBottomBar(context),
        ],
      ),
    );
  }

  Widget _buildChecklistItem(int index) {
    final item = _checklistItems[index];
    final status = item['status'] as String?;
    final isFail = status == 'fail';

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Q${index + 1}. ${item['question']}',
              style: GoogleFonts.roboto(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SegmentedButton<String>(
                    segments: const [
                      ButtonSegment<String>(
                        value: 'pass',
                        label: Text('적합'),
                        icon: Icon(Icons.check_circle_outline),
                      ),
                      ButtonSegment<String>(
                        value: 'fail',
                        label: Text('부적합'),
                        icon: Icon(Icons.error_outline),
                      ),
                    ],
                    selected: status != null ? {status} : <String>{},
                    emptySelectionAllowed: true,
                    onSelectionChanged: (Set<String> newSelection) {
                      setState(() {
                        item['status'] = newSelection.first;
                        // Reset comment if not failed? Optional. 
                        // Keeping it for now to avoid accidental data loss.
                      });
                    },
                    style: ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ),
                if (isFail) ...[
                  const SizedBox(width: 12),
                  IconButton.filledTonal(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('카메라 기능은 아직 구현되지 않았습니다.')),
                      );
                    },
                    icon: const Icon(Icons.camera_alt),
                    tooltip: '사진 증빙 추가',
                  ),
                ],
              ],
            ),
            if (isFail) ...[
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: '부적합 사유 및 코멘트',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
                  isDense: true,
                ),
                onChanged: (text) {
                  item['comment'] = text;
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: FilledButton(
          onPressed: () {
             // Validate and Submit
             ref.read(auditListProvider.notifier).completeAudit(widget.taskId);

             ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('심사 결과가 저장되었습니다.')),
             );
             Navigator.pop(context); // Go back to dashboard
          },
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            minimumSize: const Size(double.infinity, 50),
          ),
          child: Text(
            '심사 완료',
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

