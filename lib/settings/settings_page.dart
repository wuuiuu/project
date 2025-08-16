import 'package:flutter/material.dart';
import 'setting_item.dart'; // 导入 SettingItem 类
import 'setting_data_manager.dart'; // 导入 SettingDataManager 类

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final SettingDataManager _dataManager = SettingDataManager();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("设置")),
      body: ListView(
        children: [
          // 主设置项
          ..._buildMainSettings(),
          Divider(),
          // 分隔线
          _buildLogoutCell(),
          // 底部版权信息
          _buildFooter(),
        ],
      ),
    );
  }

  List<Widget> _buildMainSettings() {
    return _dataManager.mainSettings.map((item) {
      return ListTile(
        title: Text(item.title),
        trailing: item.value != null
            ? Text(item.value!, style: TextStyle(color: Colors.grey))
            : (item.hasDisclosure ? Icon(Icons.arrow_forward_ios) : null),
        onTap: () {
          _handleItemTap(item);
        },
      );
    }).toList();
  }

  void _handleItemTap(SettingItem item) {
    switch (item.actionType) {
      case ActionType.action:
        if (item.title == "清理缓存") {
          setState(() {
            _dataManager.clearCache();
          });
        }
        break;
      case ActionType.selection:
        if (item.title == "切换身份") {
          _showIdentitySelection();
        }
        break;
      default:
        break;
    }
  }

  void _showIdentitySelection() {
    print("切换身份");
    // 显示身份选择界面
  }

  Widget _buildLogoutCell() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.0), // 给容器添加一些上下内边距
      child: Center(
        // 使用 Center 使按钮居中
        child: ElevatedButton(
          onPressed: () {
            print("退出登录");
            // 处理退出登录逻辑
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white, // 设置按钮背景色（替代 primary）
            foregroundColor: Colors.grey, // 设置按钮文字颜色（替代 onPrimary）
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30), // 设置按钮圆角
            ),
            side: BorderSide(color: Colors.grey), // 设置按钮边框颜色
          ),
          child: Text(
            "退出登录",
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            "Copyright©2017-2025 v9.10.4\n鱼泡版权所有",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
