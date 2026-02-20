// import 'package:flutter/material.dart';
// import '../core/constants/app_colors.dart';
// import '../core/utils/app_localizations.dart';

// class VideoCard extends StatelessWidget {
//   const VideoCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     AppLocalizations.of(context);

//     return Container(
//       height: 170,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(26),
//         color: const Color(0xFF0B1B1F),
//         border: Border.all(color: AppColors.border),
//         boxShadow: const [
//           BoxShadow(
//             color: AppColors.shadow,
//             blurRadius: 18,
//             offset: Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Stack(
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(26),
//             child: const Image(
//               image: AssetImage('assets/images/dean_video_cover.png'),
//               fit: BoxFit.cover,
//               width: double.infinity,
//               height: double.infinity,
//             ),
//           ),

//           // Positioned(
//           //   left: 18,
//           //   bottom: 18,
//           //   child: Container(
//           //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           //     decoration: BoxDecoration(
//           //       color: AppColors.blue,
//           //       borderRadius: BorderRadius.circular(999),
//           //     ),
//           //     // child: Text(
//           //     //   t.t('welcome_message'),
//           //     //   style: const TextStyle(
//           //     //     color: Colors.white,
//           //     //     fontWeight: FontWeight.w900,
//           //     //     fontSize: 12,
//           //     //     letterSpacing: 0.6,
//           //     //   ),
//           //     // ),
//           //   ),
//           // ),

//           // const Positioned(
//           //   left: 18,
//           //   bottom: 50,
//           //   child: Text(
//           //     'A Message from the Dean',
//           //     style: TextStyle(
//           //       color: Colors.white,
//           //       fontSize: 20,
//           //       fontWeight: FontWeight.w900,
//           //     ),
//           //   ),
//           // ),

//           Center(
//             child: GestureDetector(
//               // onTap: () {
//               //   // UI-only for now; later connect video_player
//               //   showDialog(
//               //     context: context,
//               //     builder: (_) => const AlertDialog(
//               //       title: Text('Video (Mock)'),
//               //       content: Text('Hook up video_player later. UI is ready.'),
//               //     ),
//               //   );
//               // },
//               child: Container(
//                 width: 64,
//                 height: 64,
//                 decoration: BoxDecoration(
//                   color: Colors.white.withValues(alpha: 0.18),
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                     color: Colors.white.withValues(alpha: 0.28),
//                   ),
//                 ),
//                 child: const Icon(
//                   Icons.play_arrow_rounded,
//                   color: Colors.white,
//                   size: 34,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
