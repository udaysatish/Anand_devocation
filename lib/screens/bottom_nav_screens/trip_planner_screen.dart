// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:anand_dev/providers/booking_provider.dart';
// import 'package:anand_dev/providers/temple_provider.dart';
// import 'package:anand_dev/models/temple_model.dart';
// import 'package:anand_dev/routes/app_routes.dart';
// import 'package:anand_dev/screens/temple_detail_screen.dart';

// class TripPlannerScreen extends StatelessWidget {
//   const TripPlannerScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final backgroundColor = theme.colorScheme.background;
//     final surfaceColor = theme.colorScheme.surface;
//     final onSurfaceColor = theme.colorScheme.onSurface;
//     final textTheme = theme.textTheme;

//     final bookingProvider = Provider.of<BookingProvider>(context);
//     final templeProvider = Provider.of<TempleProvider>(context);
//     final tripList = bookingProvider.tripList;

//     return Scaffold(
//       backgroundColor: backgroundColor,
//       body: CustomScrollView(
//         physics: const BouncingScrollPhysics(),
//         slivers: [
//           SliverAppBar(
//             floating: true,
//             pinned: true,
//             snap: true,
//             elevation: 0,
//             backgroundColor: surfaceColor,
//             surfaceTintColor: surfaceColor,
//             title: Text(
//               'My Pilgrimage Trip',
//               style: textTheme.headlineSmall?.copyWith(
//                 fontWeight: FontWeight.w700,
//                 color: onSurfaceColor,
//               ),
//             ),
//             actions: [
//               if (tripList.isNotEmpty)
//                 IconButton(
//                   onPressed: () {
//                     _shareTrip(context, tripList);
//                   },
//                   icon: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: theme.colorScheme.surfaceVariant,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.share_rounded,
//                       size: 22,
//                       color: Color(0xFF6B7280),
//                     ),
//                   ),
//                 ),
//               if (tripList.isNotEmpty)
//                 IconButton(
//                   onPressed: () {
//                     _showTripOptions(context, bookingProvider);
//                   },
//                   icon: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade100,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.more_vert_rounded,
//                       size: 22,
//                       color: Color(0xFF6B7280),
//                     ),
//                   ),
//                 ),
//             ],
//             bottom: PreferredSize(
//               preferredSize: const Size.fromHeight(60),
//               child: tripList.isEmpty
//                   ? const SizedBox()
//                   : Container(
//                       decoration: const BoxDecoration(
//                         color: Colors.white,
//                         border: Border(
//                           bottom: BorderSide(
//                             color: Color(0xFFE5E7EB),
//                             width: 1,
//                           ),
//                         ),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 24,
//                           vertical: 16,
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 12,
//                                 vertical: 6,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFF10B981).withOpacity(0.1),
//                                 borderRadius: BorderRadius.circular(20),
//                                 border: Border.all(
//                                   color:
//                                       const Color(0xFF10B981).withOpacity(0.2),
//                                 ),
//                               ),
//                               child: Text(
//                                 '${tripList.length} Temple${tripList.length > 1 ? 's' : ''}',
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xFF10B981),
//                                 ),
//                               ),
//                             ),
//                             const Spacer(),
//                             Text(
//                               'Estimated Cost: ₹${_calculateEstimatedCost(tripList)}',
//                               style: const TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                                 color: Color(0xFF1F2937),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//             ),
//           ),
//           if (tripList.isEmpty)
//             SliverFillRemaining(
//               child: _buildEmptyState(context),
//             )
//           else
//             SliverPadding(
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//               sliver: SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                   (context, index) {
//                     final temple = tripList[index];
//                     return _buildTripCard(
//                         temple, context, index, tripList.length);
//                   },
//                   childCount: tripList.length,
//                 ),
//               ),
//             ),
//         ],
//       ),
//       floatingActionButton: tripList.isNotEmpty
//           ? Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 FloatingActionButton(
//                   onPressed: () {
//                     _planTrip(context, tripList);
//                   },
//                   backgroundColor: const Color(0xFF8B5CF6),
//                   foregroundColor: Colors.white,
//                   child: const Icon(Icons.map_rounded),
//                 ),
//                 const SizedBox(height: 16),
//                 FloatingActionButton(
//                   onPressed: () {
//                     Navigator.pushNamed(context, AppRoutes.templeListing);
//                   },
//                   backgroundColor: const Color(0xFF10B981),
//                   foregroundColor: Colors.white,
//                   child: const Icon(Icons.add_rounded),
//                 ),
//               ],
//             )
//           : null,
//     );
//   }

//   Widget _buildTripCard(
//       Temple temple, BuildContext context, int index, int total) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: const Color(0xFFE5E7EB),
//           width: 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header with Step Number
//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: const Color(0xFF8B5CF6).withOpacity(0.08),
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(20),
//                 topRight: Radius.circular(20),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       width: 32,
//                       height: 32,
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF8B5CF6),
//                         shape: BoxShape.circle,
//                       ),
//                       child: Center(
//                         child: Text(
//                           '${index + 1}',
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w700,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Text(
//                       'Day ${index + 1}',
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xFF1F2937),
//                       ),
//                     ),
//                   ],
//                 ),
//                 IconButton(
//                   onPressed: () {
//                     Provider.of<BookingProvider>(context, listen: false)
//                         .removeFromTrip(temple.id);
//                   },
//                   icon: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 8,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Icon(
//                       Icons.delete_rounded,
//                       size: 20,
//                       color: Colors.red.shade500,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // Temple Details
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Temple Image
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(12),
//                       child: Image.network(
//                         temple.images.isNotEmpty
//                             ? temple.images.first
//                             : 'https://media.istockphoto.com/id/1268716417/photo/misty-tirupathi.jpg?s=612x612&w=0&k=20&c=6tcFZEteaY9mOhZADzIRo8b8NmUqCEmsO6ZIgbfjGW0=',
//                         width: 80,
//                         height: 80,
//                         fit: BoxFit.cover,
//                         loadingBuilder: (context, child, loadingProgress) {
//                           if (loadingProgress == null) return child;
//                           return Container(
//                             width: 80,
//                             height: 80,
//                             color: Colors.grey.shade100,
//                             child: Center(
//                               child: CircularProgressIndicator(
//                                 value: loadingProgress.expectedTotalBytes !=
//                                         null
//                                     ? loadingProgress.cumulativeBytesLoaded /
//                                         loadingProgress.expectedTotalBytes!
//                                     : null,
//                                 strokeWidth: 2,
//                                 color: Colors.grey.shade300,
//                               ),
//                             ),
//                           );
//                         },
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             width: 80,
//                             height: 80,
//                             color: Colors.grey.shade100,
//                             child: Center(
//                               child: Icon(
//                                 Icons.temple_buddhist_rounded,
//                                 size: 40,
//                                 color: Colors.grey.shade300,
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                     const SizedBox(width: 16),

//                     // Temple Info
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             temple.name,
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w700,
//                               color: Color(0xFF1F2937),
//                             ),
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           const SizedBox(height: 8),
//                           Row(
//                             children: [
//                               Icon(
//                                 Icons.location_on_outlined,
//                                 size: 16,
//                                 color: Colors.grey.shade600,
//                               ),
//                               const SizedBox(width: 6),
//                               Expanded(
//                                 child: Text(
//                                   temple.location,
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 8),
//                           Row(
//                             children: [
//                               Icon(
//                                 Icons.account_circle_outlined,
//                                 size: 16,
//                                 color: Colors.grey.shade600,
//                               ),
//                               const SizedBox(width: 6),
//                               Text(
//                                 temple.deity,
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey.shade600,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 8),
//                           Row(
//                             children: [
//                               Icon(
//                                 Icons.star_rounded,
//                                 size: 16,
//                                 color: Colors.amber.shade600,
//                               ),
//                               const SizedBox(width: 4),
//                               Text(
//                                 temple.rating.toString(),
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xFF1F2937),
//                                 ),
//                               ),
//                               Text(
//                                 ' (${temple.reviewCount})',
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.grey.shade600,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),

//                 // Temple Facilities (if available)
//                 if (temple.facilities.isNotEmpty)
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Facilities',
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.grey.shade700,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Wrap(
//                         spacing: 8,
//                         runSpacing: 4,
//                         children: temple.facilities.take(3).map((facility) {
//                           return Chip(
//                             label: Text(
//                               facility,
//                               style: const TextStyle(fontSize: 11),
//                             ),
//                             backgroundColor:
//                                 const Color(0xFF10B981).withOpacity(0.1),
//                             labelStyle: const TextStyle(
//                               color: Color(0xFF10B981),
//                               fontWeight: FontWeight.w500,
//                             ),
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 8,
//                               vertical: 2,
//                             ),
//                             visualDensity: VisualDensity.compact,
//                           );
//                         }).toList(),
//                       ),
//                       const SizedBox(height: 20),
//                     ],
//                   ),

//                 // Estimated Cost
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade50,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Estimated Cost',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                       Text(
//                         '₹${temple.startingPrice.toInt()}',
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w700,
//                           color: Color(0xFF8B5CF6),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 // Action Buttons
//                 Row(
//                   children: [
//                     Expanded(
//                       child: ElevatedButton.icon(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) =>
//                                   TempleDetailScreen(templeId: temple.id),
//                             ),
//                           );
//                         },
//                         icon: const Icon(
//                           Icons.book_online_rounded,
//                           size: 18,
//                         ),
//                         label: const Text(
//                           'Book Darshan',
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF8B5CF6),
//                           foregroundColor: Colors.white,
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 0,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: OutlinedButton.icon(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) =>
//                                   TempleDetailScreen(templeId: temple.id),
//                             ),
//                           );
//                         },
//                         icon: const Icon(
//                           Icons.info_outline_rounded,
//                           size: 18,
//                         ),
//                         label: const Text(
//                           'View Details',
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                         style: OutlinedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           side: BorderSide(
//                             color: Colors.grey.shade300,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEmptyState(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(40),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             width: 150,
//             height: 150,
//             decoration: BoxDecoration(
//               color: Colors.grey.shade100,
//               shape: BoxShape.circle,
//             ),
//             child: Center(
//               child: Icon(
//                 Icons.travel_explore_rounded,
//                 size: 80,
//                 color: Colors.grey.shade300,
//               ),
//             ),
//           ),
//           const SizedBox(height: 32),
//           const Text(
//             'Your Pilgrimage Journey Awaits',
//             style: TextStyle(
//               fontSize: 28,
//               fontWeight: FontWeight.w800,
//               color: Color(0xFF1F2937),
//               height: 1.2,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 16),
//           const Text(
//             'Plan your spiritual journey by adding temples to your trip. Create personalized itineraries and manage all your visits in one place.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 16,
//               color: Color(0xFF6B7280),
//               height: 1.6,
//             ),
//           ),
//           const SizedBox(height: 40),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: () {
//                 Navigator.pushNamed(context, AppRoutes.templeListing);
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF8B5CF6),
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(vertical: 18),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 elevation: 0,
//                 shadowColor: const Color(0xFF8B5CF6).withOpacity(0.3),
//               ),
//               child: const Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.explore_rounded, size: 22),
//                   SizedBox(width: 12),
//                   Text(
//                     'Explore Temples',
//                     style: TextStyle(
//                       fontSize: 17,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//           SizedBox(
//             width: double.infinity,
//             child: OutlinedButton(
//               onPressed: () {
//                 _addSampleTemples(context);
//               },
//               style: OutlinedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(vertical: 18),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 side: BorderSide(
//                   color: Colors.grey.shade300,
//                 ),
//               ),
//               child: const Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.add_circle_outline_rounded, size: 22),
//                   SizedBox(width: 12),
//                   Text(
//                     'Add Sample Temples',
//                     style: TextStyle(
//                       fontSize: 17,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   int _calculateEstimatedCost(List<Temple> temples) {
//     return temples.fold(
//       0,
//       (sum, temple) => sum + temple.startingPrice.toInt(),
//     );
//   }

//   void _shareTrip(BuildContext context, List<Temple> temples) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Share Your Trip',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF1F2937),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 'Share your ${temples.length}-temple pilgrimage plan',
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey.shade600,
//                 ),
//               ),
//               const SizedBox(height: 24),
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: () {
//                         Navigator.pop(context);
//                         // Share via WhatsApp
//                       },
//                       icon: const Icon(Icons.message_rounded),
//                       label: const Text('WhatsApp'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF25D366),
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: () {
//                         Navigator.pop(context);
//                         // Share via Email
//                       },
//                       icon: const Icon(Icons.email_rounded),
//                       label: const Text('Email'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.grey.shade800,
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   void _showTripOptions(BuildContext context, BookingProvider bookingProvider) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Trip Options',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF1F2937),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               _buildOptionItem(
//                 icon: Icons.print_rounded,
//                 title: 'Print Itinerary',
//                 onTap: () {
//                   Navigator.pop(context);
//                   // Print itinerary
//                 },
//               ),
//               _buildOptionItem(
//                 icon: Icons.download_rounded,
//                 title: 'Download PDF',
//                 onTap: () {
//                   Navigator.pop(context);
//                   // Download PDF
//                 },
//               ),
//               _buildOptionItem(
//                 icon: Icons.delete_outline_rounded,
//                 title: 'Clear All Temples',
//                 color: Colors.red,
//                 onTap: () {
//                   Navigator.pop(context);
//                   _clearAllTemples(context, bookingProvider);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildOptionItem({
//     required IconData icon,
//     required String title,
//     Color? color,
//     required VoidCallback onTap,
//   }) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         borderRadius: BorderRadius.circular(12),
//         onTap: onTap,
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 12),
//           child: Row(
//             children: [
//               Icon(
//                 icon,
//                 size: 24,
//                 color: color ?? const Color(0xFF6B7280),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: color ?? const Color(0xFF1F2937),
//                   ),
//                 ),
//               ),
//               Icon(
//                 Icons.arrow_forward_ios_rounded,
//                 size: 16,
//                 color: Colors.grey.shade400,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void _clearAllTemples(BuildContext context, BookingProvider bookingProvider) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           title: const Text(
//             'Clear All Temples',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           content: const Text(
//             'Are you sure you want to remove all temples from your trip? This action cannot be undone.',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text(
//                 'Cancel',
//                 style: TextStyle(color: Color(0xFF6B7280)),
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 // Clear all temples from trip
//                 bookingProvider.tripList.clear();
//                 bookingProvider.notifyListeners();
//                 Navigator.pop(context);

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text('All temples removed from trip'),
//                     backgroundColor: Colors.green,
//                     behavior: SnackBarBehavior.floating,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.all(Radius.circular(12)),
//                     ),
//                   ),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red,
//                 foregroundColor: Colors.white,
//               ),
//               child: const Text('Clear All'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _planTrip(BuildContext context, List<Temple> temples) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           title: const Text(
//             'Plan Your Journey',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           content: Text(
//             'View your ${temples.length}-temple pilgrimage on a map and plan the optimal route.',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Not Now'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 // Navigate to map view
//                 _showTripMap(context, temples);
//               },
//               child: const Text('View on Map'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _showTripMap(BuildContext context, List<Temple> temples) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       builder: (context) {
//         return SizedBox(
//           height: MediaQuery.of(context).size.height * 0.8,
//           child: Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(24),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text(
//                       'Trip Route Map',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                     IconButton(
//                       onPressed: () => Navigator.pop(context),
//                       icon: const Icon(Icons.close_rounded),
//                     ),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child: Container(
//                   color: Colors.grey.shade100,
//                   child: Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.map_rounded,
//                           size: 80,
//                           color: Colors.grey.shade400,
//                         ),
//                         const SizedBox(height: 20),
//                         const Text(
//                           'Map View Coming Soon',
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         Text(
//                           '${temples.length} temples in your trip',
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.grey.shade600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   void _addSampleTemples(BuildContext context) {
//     final bookingProvider =
//         Provider.of<BookingProvider>(context, listen: false);
//     final templeProvider = Provider.of<TempleProvider>(context, listen: false);

//     // Add first 3 temples from the dummy data
//     final sampleTemples = templeProvider.temples.take(3).toList();

//     for (final temple in sampleTemples) {
//       if (!bookingProvider.tripList.any((t) => t.id == temple.id)) {
//         bookingProvider.addToTrip(temple);
//       }
//     }

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: const Text('Sample temples added to your trip'),
//         backgroundColor: Colors.green,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//       ),
//     );
//   }
// }
