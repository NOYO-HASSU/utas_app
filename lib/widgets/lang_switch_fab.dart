
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../core/constants/app_colors.dart';
// import '../providers/app_state_provider.dart';

// class LangSwitchFab extends StatelessWidget {
//   const LangSwitchFab({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final app = context.watch<AppStateProvider>();
//     final label = app.locale.languageCode.toUpperCase();

//     return FloatingActionButton(
//       onPressed: () => context.read<AppStateProvider>().toggleLocale(),
//       backgroundColor: Colors.white,
//       elevation: 8,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
//       child: Text(
//         label,
//         style: const TextStyle(
//           color: AppColors.darkBlue,
//           fontWeight: FontWeight.w900,
//           letterSpacing: 1.0,
//         ),
//       ),
//     );
//   }
// }
