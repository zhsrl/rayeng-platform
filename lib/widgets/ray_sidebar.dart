// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:heroicons/heroicons.dart';
// import 'package:leahub/core/widgets/lea_dialog.dart';
// import 'package:leahub/features/auth/view/sign_in_dialog.dart';
// import 'package:leahub/features/home/view/desktop/widgets/dialog_logout.dart';
// import 'package:leahub/core/providers/user_provider.dart';
// import 'package:leahub/core/theme/app_theme.dart';
// import 'package:leahub/core/widgets/lea_button.dart';
// import 'package:leahub/features/home/model/drawer_type.dart';
// import 'package:loading_animation_widget/loading_animation_widget.dart';
// import 'package:rayenglish/core/theme/app_theme.dart';
// import 'package:rayenglish/widgets/ray_button.dart';

// class LeaSidebar extends ConsumerStatefulWidget {
//   const LeaSidebar({
//     super.key,
//     this.selectedPath,
//     this.onItemSelected,
//     this.onDrawerItemSelected,
//   });

//   final String? selectedPath;

//   final void Function(String? path)? onItemSelected;
//   final void Function(DrawerType? type)? onDrawerItemSelected;

//   @override
//   ConsumerState<LeaSidebar> createState() => _LeaSidebarState();
// }

// class _LeaSidebarState extends ConsumerState<LeaSidebar> {
//   bool _isHovered = false;
//   bool isExpanded = true;
//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final student = ref.watch(authStateChangesProvider).value;

//     final authController = ref.watch(authControllerProvider.notifier);
//     return ConstrainedBox(
//       constraints: BoxConstraints(
//         maxWidth: isExpanded == false ? 240 : 80,
//         minWidth: isExpanded == false ? 240 : 80,
//         maxHeight: double.infinity,
//         minHeight: 700,
//       ),
//       child: AnimatedContainer(
//         duration: Duration(milliseconds: 400),
//         padding: EdgeInsets.symmetric(
//           vertical: isExpanded == false ? 50 : 30,
//           horizontal: isExpanded == false ? 30 : 20,
//         ),
//         decoration: BoxDecoration(
//           color: Theme.of(context).primaryColor,
//           borderRadius: BorderRadius.circular(!isExpanded ? 30 : 25),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Column(
//               crossAxisAlignment: !isExpanded
//                   ? CrossAxisAlignment.start
//                   : CrossAxisAlignment.center,
//               children: [
//                 MouseRegion(
//                   onEnter: (event) {
//                     setState(() {
//                       _isHovered = true;
//                     });
//                   },
//                   onExit: (event) {
//                     setState(() {
//                       _isHovered = false;
//                     });
//                   },
//                   cursor: SystemMouseCursors.resizeRight,
//                   child: AnimatedSwitcher(
//                     duration: Duration(milliseconds: 600),
//                     child: isExpanded == false
//                         ? Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               SvgPicture.asset(
//                                 '/images/leahub-white.svg',
//                                 width: 126,
//                               ),
//                               GestureDetector(
//                                 onTap: () {
//                                   setState(() {
//                                     isExpanded = true;
//                                   });
//                                 },
//                                 child: Tooltip(
//                                   message: 'Закрыть панель',
//                                   child: HeroIcon(
//                                     HeroIcons.arrowLeftStartOnRectangle,
//                                     color: Theme.of(context)
//                                         .colorScheme
//                                         .onPrimary
//                                         .withAlpha(80),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           )
//                         : _isHovered
//                             ? GestureDetector(
//                                 onTap: () {
//                                   setState(() {
//                                     isExpanded = false;
//                                   });
//                                 },
//                                 child: Tooltip(
//                                   message: 'Открыть панель',
//                                   child: SizedBox(
//                                     width: double.infinity,
//                                     height: 45,
//                                     child: HeroIcon(
//                                       HeroIcons.window,
//                                       color: Theme.of(context)
//                                           .colorScheme
//                                           .onPrimary,
//                                     ),
//                                   ),
//                                 ),
//                               )
//                             : SvgPicture.asset(
//                                 alignment: Alignment.topCenter,
//                                 '/images/leahub-short.svg',
//                                 width: 66,
//                               ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 45,
//                 ),
//                 DesktopSidebarItem(
//                   icon: HeroIcons.home,
//                   expanded: isExpanded,
//                   selected: widget.selectedPath == '/dashboard',
//                   title: 'sidebar-dashboard'.tr(),
//                   path: '/dashboard',
//                   onTap: widget.onItemSelected,
//                 ),
//                 if (student != null)
//                   DesktopSidebarItem(
//                     icon: HeroIcons.square3Stack3d,
//                     expanded: isExpanded,
//                     selected: widget.selectedPath == '/my-courses',
//                     path: '/my-courses',
//                     title: 'sidebar-my-courses'.tr(),
//                     onTap: widget.onItemSelected,
//                   ),
//                 DesktopSidebarItem(
//                   icon: HeroIcons.bookOpen,
//                   expanded: isExpanded,
//                   selected: widget.selectedPath == '/all-courses',
//                   path: '/all-courses',
//                   title: 'sidebar-all-courses'.tr(),
//                   onTap: widget.onItemSelected,
//                 ),
//                 if (student != null)
//                   DesktopSidebarItem(
//                     expanded: isExpanded,
//                     icon: HeroIcons.chatBubbleOvalLeft,
//                     title: 'sidebar-message'.tr(),
//                     path: '/message',
//                     drawerOnTap: () =>
//                         widget.onDrawerItemSelected!(DrawerType.message),
//                   ),
//                 Divider(
//                   height: 1,
//                   color: Color(0xFF1C1C1C),
//                 ),
//                 SizedBox(
//                   height: 30,
//                 ),
//                 DesktopSidebarItem(
//                   icon: HeroIcons.cog6Tooth,
//                   expanded: isExpanded,
//                   title: 'sidebar-settings'.tr(),
//                   path: '/settings',
//                   drawerOnTap: () =>
//                       widget.onDrawerItemSelected!(DrawerType.settings),
//                 ),
//                 if (student != null)
//                   DesktopSidebarItem(
//                     expanded: isExpanded,
//                     icon: HeroIcons.questionMarkCircle,
//                     title: 'sidebar-help'.tr(),
//                     path: '/help',
//                     drawerOnTap: () =>
//                         widget.onDrawerItemSelected!(DrawerType.help),
//                   ),
//               ],
//             ),
//             student != null
//                 ? ref.watch(studentFutureProvider).when(
//                     data: (data) {
//                       if (data == null) return SizedBox();

//                       return StudentProfileItem(
//                         closeTap: () {
//                           dialogLogOut(
//                             context,
//                             onCancelPressed: () => context.pop(),
//                             onYesPressed: () async {
//                               await authController.signOut();
//                               context.pop();
//                             },
//                           );
//                         },
//                         name: data.name,
//                         surname: data.surname,
//                         expanded: isExpanded,
//                         expandedProfileOnTap: () =>
//                             widget.onDrawerItemSelected!(DrawerType.settings),
//                       );
//                     },
//                     error: (e, st) {
//                       debugPrint("Error: $st");
//                       return Text(
//                         e.toString(),
//                         style: TextStyle(
//                           color: Colors.white,
//                         ),
//                       );
//                     },
//                     loading: () {
//                       return Center(
//                         child: LoadingAnimationWidget.fourRotatingDots(
//                           color: Colors.white,
//                           size: 15,
//                         ),
//                       );
//                     },
//                   )
//                 : isExpanded == false
//                     ? RayButton(
                        
//                         text
//                         onPressed: () {
//                           // showLeaDialog(
//                           //   context,
//                           //   content:
//                           //       SizedBox(width: 400, child: SignInDialog()),
//                           // );
//                         },
//                       )
//                     : GestureDetector(
//                         onTap: () {
//                           // showLeaDialog(
//                           //   context,
//                           //   content:
//                           //       SizedBox(width: 400, child: SignInDialog()),
//                           // );
//                         },
//                         child: HeroIcon(
//                           HeroIcons.arrowLeftOnRectangle,
//                           color: Colors.white,
//                         ),
//                       ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class DesktopSidebarItem extends StatelessWidget {
//   const DesktopSidebarItem(
//       {super.key,
//       this.selected,
//       required this.icon,
//       this.title,
//       this.onTap,
//       this.expanded,
//       this.path,
//       this.drawerOnTap});

//   final bool? selected;
//   final bool? expanded;
//   final HeroIcons icon;
//   final String? title;
//   final String? path;
//   final void Function(String? path)? onTap;
//   final VoidCallback? drawerOnTap;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap != null
//           ? () {
//               if (path != null || onTap != null) {
//                 onTap!(path!);
//               }
//             }
//           : drawerOnTap,
//       child: Padding(
//         padding: const EdgeInsets.only(bottom: 30.0),
//         child: expanded == true
//             ? selected == true
//                 ? HeroIcon(
//                     icon,
//                     color: AppTheme.secondary,
//                     style: HeroIconStyle.solid,
//                   )
//                 : HeroIcon(
//                     icon,
//                     color: Colors.white,
//                     style: HeroIconStyle.outline,
//                   )
//             : Row(
//                 children: [
//                   selected == true
//                       ? HeroIcon(
//                           icon,
//                           color: AppTheme.secondary,
//                           style: HeroIconStyle.solid,
//                         )
//                       : HeroIcon(
//                           icon,
//                           color: Colors.white,
//                           style: HeroIconStyle.outline,
//                         ),
//                   SizedBox(
//                     width: 12,
//                   ),
//                   Text(
//                     title ?? '',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w500,
//                       fontSize: 16,
//                     ),
//                   )
//                 ],
//               ),
//       ),
//     );
//   }
// }

// class StudentProfileItem extends StatelessWidget {
//   const StudentProfileItem({
//     super.key,
//     this.closeTap,
//     this.name,
//     this.surname,
//     this.expanded,
//     this.expandedProfileOnTap,
//   });

//   final VoidCallback? closeTap;
//   final VoidCallback? expandedProfileOnTap;
//   final String? name;
//   final String? surname;
//   final bool? expanded;

//   @override
//   Widget build(BuildContext context) {
//     if (expanded == false) {
//       // NOT EXPANDED PROFILE WIDGET
//       return Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 40,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: AppTheme.secondary,
//                 ),
//                 child: Center(
//                   child: Text(
//                     '${name!.substring(0, 1)}${surname!.substring(0, 1)}',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 width: 12,
//               ),
//               Text(
//                 '$name\n$surname',
//                 style: TextStyle(
//                   fontWeight: FontWeight.w500,
//                   color: Colors.white,
//                   fontSize: 14,
//                 ),
//               ),
//             ],
//           ),
//           GestureDetector(
//             onTap: closeTap,
//             child: HeroIcon(
//               HeroIcons.arrowRightOnRectangle,
//               color: Colors.white,
//             ),
//           ),
//         ],
//       );
//     } else {
//       // EXPANDED PROFILE WIDGET
//       return GestureDetector(
//         onTap: expandedProfileOnTap,
//         child: Container(
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: AppTheme.accent1,
//           ),
//           width: 40,
//           height: 40,
//           padding: EdgeInsets.all(10),
//           child: Center(
//             child: HeroIcon(
//               HeroIcons.user,
//               color: Colors.white,
//             ),
//           ),
//         ),
//       );
//     }
//   }
// }