import 'package:flutter/material.dart';
import 'package:journey/widgets/custom_empty_section_with_btn.dart';

class CreateJournalScreen extends StatefulWidget {
  const CreateJournalScreen({super.key});

  @override
  State<CreateJournalScreen> createState() => _CreateJournalScreenState();
}

class _CreateJournalScreenState extends State<CreateJournalScreen> {
  late PageController _pageController;
  int _currentPage = 0;
  final List<String> _pages = ['Cover Page', 'Page 1'];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      final page = _pageController.page?.round() ?? 0;
      if (page != _currentPage) {
        setState(() {
          _currentPage = page;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _addNewPage() {
    setState(() {
      _pages.add('Page ${_pages.length}');
    });
    _pageController.jumpToPage(_pages.length);
  }

  void _deletePage(int index) {
    if (_pages.length > 1 && index > 0) {
      setState(() {
        _pages.removeAt(index);
        if (_currentPage >= _pages.length) {
          _currentPage = _pages.length - 1;
          _pageController.jumpToPage(_currentPage);
        } else if (_currentPage > index) {
          _currentPage--;
          _pageController.jumpToPage(_currentPage);
        }
      });
    }
  }

  void _goToPage(int index) {
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text("Create Jorunal"),
        bottom: PreferredSize(
          preferredSize: Size.copy(Size(double.infinity, 45.0)),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ...List.generate(_pages.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _SegmentButton(
                      label: _pages[index],
                      isSelected: _currentPage == index,
                      onTap: () => _goToPage(index),
                      onLongPress: index > 0 ? () => _deletePage(index) : null,
                    ),
                  );
                }),
                _AddButton(onTap: _addNewPage),
              ],
            ),
          ),
        ),
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: _pages.length,
        itemBuilder: (context, index) {
          return _PageContent(
            key: ValueKey(_pages[index]),
            pageTitle: _pages[index],
            pageNumber: index + 1,
            totalPages: _pages.length,
            canDelete: index > 0,
          );
        },
      ),
    );
  }
}

class _PageContent extends StatefulWidget {
  final String pageTitle;
  final int pageNumber;
  final int totalPages;
  final bool canDelete;

  const _PageContent({
    super.key,
    required this.pageTitle,
    required this.pageNumber,
    required this.totalPages,
    required this.canDelete,
  });

  @override
  State<_PageContent> createState() => _PageContentState();
}

class _PageContentState extends State<_PageContent>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController _controller = TextEditingController();

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: widget.pageNumber == 1
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomEmptySectionWithBtn(
                  icon: Icons.photo_album,
                  title: "Create a cover page",
                  subtitle: "Every journey needs a starting point",
                  buttonText: "Add a cover",
                  onPressed: () {},
                ),
              ],
            )
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          
        ],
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
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: const Row(
            children: [
              Icon(Icons.add, color: Colors.white, size: 22),
              Text("Add", style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}
