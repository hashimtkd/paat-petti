abstract class BottomNavEvent {}

class BottomNavTabChangeEvent extends BottomNavEvent {
  final int index;
  BottomNavTabChangeEvent({required this.index});
}
