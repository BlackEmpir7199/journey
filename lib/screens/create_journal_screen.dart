import 'package:flutter/material.dart';

class CreateJournalScreen extends StatefulWidget {
  const CreateJournalScreen({super.key});

  @override
  State<CreateJournalScreen> createState() => _CreateJournalScreenState();
}

class _CreateJournalScreenState extends State<CreateJournalScreen> {
  int _currentPage = 0;
  final List<String> _pages = ['Cover Page', 'Page 1'];

  void _addNewPage() {
    setState(() {
      _pages.add('Page ${_pages.length}');
      _currentPage = _pages.length - 1;
    });
  }

  void _selectPage(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _deletePage(int index) {
    if (_pages.length > 1 && index > 0) {
      setState(() {
        _pages.removeAt(index);
        if (_currentPage >= _pages.length) {
          _currentPage = _pages.length - 1;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: Navigator.of(context).pop,
          icon: Icon(Icons.arrow_back),
        ),
        automaticallyImplyLeading: false,
        title: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              // Back Button (always shows first page)
              _SegmentButton(
                label: _pages[0],
                isSelected: _currentPage == 0,
                onTap: () => _selectPage(0),
              ),
              const SizedBox(width: 8),

              // Dynamic page buttons
              ...List.generate(_pages.length - 1, (index) {
                final pageIndex = index + 1;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _SegmentButton(
                    label: _pages[pageIndex],
                    isSelected: _currentPage == pageIndex,
                    onTap: () => _selectPage(pageIndex),
                    onLongPress: () => _deletePage(pageIndex),
                  ),
                );
              }),

              // Add Button
              _AddButton(onTap: _addNewPage),
            ],
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _pages[_currentPage],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              'Page ${_currentPage + 1} of ${_pages.length}',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            if (_currentPage > 0) ...[
              const SizedBox(height: 24),
              Text(
                'Long press to delete this page',
                style: TextStyle(fontSize: 14, color: Colors.grey[500]),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const _SegmentButton({
    this.label,
    this.icon,
    this.isSelected = false,
    required this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              Icon(
                icon,
                size: 18,
                color: isSelected ? Colors.blue : Colors.black87,
              ),
            if (icon != null && label != null) const SizedBox(width: 8),
            if (label != null)
              Text(
                label!,
                style: TextStyle(
                  color: isSelected ? Colors.blue : Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AddButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 22),
      ),
    );
  }
}
