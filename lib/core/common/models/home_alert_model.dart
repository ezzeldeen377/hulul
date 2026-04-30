import 'dart:ui';

class HomeAlertModel {
  final String title;
  final String iconPath;
  final Color color;
  HomeAlertModel(this.title, this.iconPath, this.color);
  @override
  String toString() {
    return 'HomeAlertModel(title: $title, iconPath: $iconPath)';
  }
}
