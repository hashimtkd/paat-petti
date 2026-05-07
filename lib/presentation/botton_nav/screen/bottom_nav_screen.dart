import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/presentation/botton_nav/bloc/bottom_nav_bloc.dart';
import 'package:paat_petti/presentation/botton_nav/bloc/bottom_nav_event.dart';
import 'package:paat_petti/presentation/botton_nav/bloc/bottom_nav_state.dart';
import 'package:paat_petti/presentation/botton_nav/controller/bottom_nav_controller.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  final navController = BottomNavController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<BottomNavBloc, BottomNavState>(
        builder: (context, state) {
          if (state is BottomCurrentState) {
            return navController.screens[state.index];
          }
          return navController.screens[0];
        },
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: AppColors.bottomNavBarTopLineColor.withOpacity(0.5),
              width: 0.5,
            ),
          ),
        ),
        child: BlocBuilder<BottomNavBloc, BottomNavState>(
          builder: (context, state) {
            if (state is BottomCurrentState) {
              return BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                currentIndex: state.index,
                onTap: (index) {
                  context.read<BottomNavBloc>().add(
                    BottomNavTabChangeEvent(index: index),
                  );
                },
                items: [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: AppStrings.home,
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.music_note),
                    label: AppStrings.music,
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.search),
                    label: AppStrings.search,
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.library_music),
                    label: AppStrings.library,
                  ),
                ],
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
