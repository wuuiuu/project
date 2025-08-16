import 'setting_item.dart';

class SettingDataManager {
  List<SettingItem> mainSettings = [];

  SettingDataManager() {
    reloadData();
  }

  void reloadData() {
    mainSettings = [
      SettingItem(
        title: "账号与安全中心",
        hasDisclosure: true,
        actionType: ActionType.navigation,
      ),
      SettingItem(
        title: "通知与提醒",
        hasDisclosure: true,
        actionType: ActionType.navigation,
      ),
      SettingItem(
        title: "隐私保护",
        hasDisclosure: true,
        actionType: ActionType.navigation,
      ),
      SettingItem(
        title: "版本更新",
        value: "9.10.4",
        hasDisclosure: false,
        actionType: ActionType.display,
      ),
      SettingItem(
        title: "切换身份",
        value: "老板",
        hasDisclosure: true,
        actionType: ActionType.selection,
      ),
      SettingItem(
        title: "清理缓存",
        value: "1.90MB",
        hasDisclosure: false,
        actionType: ActionType.action,
      ),
    ];
  }

  void updateValue(String? newValue, String title) {
    var index = mainSettings.indexWhere((item) => item.title == title);
    if (index != -1) {
      mainSettings[index].value = newValue;
    }
  }

  void clearCache() {
    updateValue("0MB", "清理缓存");
  }

  void switchIdentity(String identity) {
    updateValue(identity, "切换身份");
  }
}
