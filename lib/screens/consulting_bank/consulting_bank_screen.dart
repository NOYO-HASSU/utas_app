import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_snackbar.dart';

class ConsultingBankScreen extends StatefulWidget {
  const ConsultingBankScreen({super.key});

  @override
  State<ConsultingBankScreen> createState() => _ConsultingBankScreenState();
}

class _ConsultingBankScreenState extends State<ConsultingBankScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'PDFs',
    'Guidelines',
    'Templates',
    'Forms',
  ];

  final List<FileItem> files = [
    FileItem(
      name: 'Consultation Guidelines 2024.pdf',
      category: 'Guidelines',
      size: '2.4 MB',
      date: 'Jan 10, 2024',
      icon: Icons.picture_as_pdf,
    ),
    FileItem(
      name: 'Career Path Consultation Form.pdf',
      category: 'Forms',
      size: '1.8 MB',
      date: 'Dec 28, 2023',
      icon: Icons.picture_as_pdf,
    ),
    FileItem(
      name: 'Academic Planning Template.docx',
      category: 'Templates',
      size: '890 KB',
      date: 'Dec 15, 2023',
      icon: Icons.description,
    ),
    FileItem(
      name: 'Student Consultation Archive 2024.pdf',
      category: 'PDFs',
      size: '5.2 MB',
      date: 'Dec 10, 2023',
      icon: Icons.picture_as_pdf,
    ),
    FileItem(
      name: 'Consultation Best Practices.pdf',
      category: 'Guidelines',
      size: '3.1 MB',
      date: 'Nov 30, 2023',
      icon: Icons.picture_as_pdf,
    ),
    FileItem(
      name: 'Research Consultation Template.docx',
      category: 'Templates',
      size: '1.2 MB',
      date: 'Nov 25, 2023',
      icon: Icons.description,
    ),
  ];

  late List<FileItem> filteredFiles;

  @override
  void initState() {
    super.initState();
    filteredFiles = files;
    _searchController.addListener(_filterFiles);
  }

  void _filterFiles() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredFiles = files.where((file) {
        final matchesSearch =
            file.name.toLowerCase().contains(query) ||
            file.category.toLowerCase().contains(query);
        final matchesCategory =
            _selectedCategory == 'All' || file.category == _selectedCategory;
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  void _onCategoryChanged(String category) {
    setState(() {
      _selectedCategory = category;
      _filterFiles();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search files...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.textSecondary,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.clear,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () {
                            _searchController.clear();
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: AppColors.darkBlue,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: AppColors.white.withAlpha(100),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),

            // Category Filter
            SizedBox(
              height: 50,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = category == _selectedCategory;
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (_) => _onCategoryChanged(category),
                      backgroundColor: AppColors.white.withAlpha(100),
                      selectedColor: AppColors.darkBlue.withValues(alpha: 0.15),
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.darkBlue
                            : AppColors.border,
                        width: isSelected ? 2 : 1,
                      ),
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? AppColors.darkBlue
                            : AppColors.textPrimary,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // File List
            if (filteredFiles.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 60),
                child: Column(
                  children: [
                    Icon(
                      Icons.folder_open_outlined,
                      size: 64,
                      color: AppColors.textSecondary.withValues(alpha: 0.3),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No files found',
                      style: TextStyle(
                        color: AppColors.textSecondary.withValues(alpha: 0.6),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  children: List.generate(
                    filteredFiles.length,
                    (index) => _FileCard(file: filteredFiles[index]),
                  ),
                ),
              ),

            const SizedBox(height: 26),
          ],
        ),
      ),
    );
  }
}

class _FileCard extends StatelessWidget {
  final FileItem file;

  const _FileCard({required this.file});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white.withAlpha(100),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // File Icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.white.withAlpha(100),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(file.icon, color: AppColors.darkBlue, size: 28),
          ),
          const SizedBox(width: 14),

          // File Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.darkBlue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        file.category,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkBlue,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      file.size,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      file.date,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Download Button
          Material(
            color: Colors.white,
            child: InkWell(
              onTap: () {
                CustomSnackbar.show(
                  context,
                  message: 'Downloading ${file.name}...',
                  type: SnackbarType.info,
                );
              },
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.download_outlined,
                  color: AppColors.darkBlue,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FileItem {
  final String name;
  final String category;
  final String size;
  final String date;
  final IconData icon;

  FileItem({
    required this.name,
    required this.category,
    required this.size,
    required this.date,
    required this.icon,
  });
}

// class _InfoItem extends StatelessWidget {
//   final IconData icon;
//   final String text;

//   const _InfoItem({required this.icon, required this.text});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: AppColors.blue.withValues(alpha: 0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Icon(icon, size: 18, color: AppColors.blue),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Text(
//             text,
//             style: const TextStyle(
//               color: AppColors.textPrimary,
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
