import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../services/history_service.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<HistoryItem> _history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  void _loadHistory() {
    setState(() {
      _history = HistoryService.getHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.retroBeige,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.keyText),
        title: const Text('HISTORY',
            style: TextStyle(
                fontFamily: 'RetroPixel',
                fontWeight: FontWeight.bold,
                color: AppTheme.keyText)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppTheme.keyText),
            onPressed: () {
              if (_history.isEmpty) return;
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: AppTheme.retroBeige,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                    side: const BorderSide(color: AppTheme.keyText, width: 2),
                  ),
                  title: const Text(
                    '清除历史',
                    style: TextStyle(
                      fontFamily: 'RetroPixel',
                      fontWeight: FontWeight.bold,
                      color: AppTheme.keyText,
                    ),
                  ),
                  content: const Text(
                    '确定要删除所有历史记录吗？',
                    style: TextStyle(
                      fontFamily: 'RetroPixel',
                      color: AppTheme.keyText,
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        '取消',
                        style: TextStyle(
                          fontFamily: 'RetroPixel',
                          color: AppTheme.keyText,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        await HistoryService.clearHistory();
                        _loadHistory();
                        if (context.mounted) Navigator.pop(context);
                      },
                      child: const Text(
                        '确定',
                        style: TextStyle(
                          fontFamily: 'RetroPixel',
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: _history.isEmpty
          ? Center(
              child: Text(
                'NO HISTORY',
                style: TextStyle(
                    fontFamily: 'RetroPixel',
                    color: AppTheme.keyText.withOpacity(0.5)),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _history.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = _history[index];
                return Dismissible(
                  key: Key(item.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child:
                        const Icon(Icons.delete_outline, color: Colors.white),
                  ),
                  onDismissed: (direction) async {
                    await HistoryService.deleteItem(item.id);
                    setState(() {
                      _history.removeAt(index);
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.retroBeige,
                      borderRadius: BorderRadius.circular(4),
                      border:
                          Border.all(color: AppTheme.keyText.withOpacity(0.2)),
                      boxShadow: [
                        const BoxShadow(
                          color: Colors.white,
                          offset: Offset(-1, -1),
                          blurRadius: 0,
                        ),
                        BoxShadow(
                          color: AppTheme.shadowDark.withOpacity(0.2),
                          offset: const Offset(2, 2),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.category.toUpperCase(),
                              style: TextStyle(
                                fontFamily: 'RetroPixel',
                                color: AppTheme.keyText.withOpacity(0.8),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              DateFormat('MM-dd HH:mm').format(item.timestamp),
                              style: TextStyle(
                                fontFamily: 'RetroPixel',
                                color: AppTheme.keyText.withOpacity(0.6),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (item.category == 'Calculator')
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.expression,
                                  style: TextStyle(
                                    fontFamily: 'RetroPixel',
                                    fontSize: 16,
                                    color: AppTheme.keyText.withOpacity(0.8),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '= ${item.targetAmount}',
                                style: const TextStyle(
                                  fontFamily: 'RetroPixel',
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.keyText,
                                ),
                              ),
                            ],
                          )
                        else
                          Row(
                            children: [
                              Text(
                                '${item.expression} ${item.sourceUnit}',
                                style: TextStyle(
                                  fontFamily: 'RetroPixel',
                                  fontSize: 16,
                                  color: AppTheme.keyText.withOpacity(0.8),
                                ),
                              ),
                              const Spacer(),
                              const Icon(Icons.arrow_forward,
                                  size: 16, color: AppTheme.keyText),
                              const Spacer(),
                              Text(
                                '${item.targetAmount} ${item.targetUnit}',
                                style: const TextStyle(
                                  fontFamily: 'RetroPixel',
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.keyText,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
