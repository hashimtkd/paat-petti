abstract class BottomNavState {}

class BottomCurrentState extends BottomNavState {
  final int index;
  BottomCurrentState({required this.index});
}
