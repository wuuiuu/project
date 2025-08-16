enum ActionType { navigation, display, selection, action }

class SettingItem {
  final String title;
  String? value;
  final bool hasDisclosure;
  final ActionType actionType;

  SettingItem({
    required this.title,
    this.value,
    required this.hasDisclosure,
    required this.actionType,
  });
}
