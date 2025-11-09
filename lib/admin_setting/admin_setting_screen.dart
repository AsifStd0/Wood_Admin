import 'package:flutter/material.dart';

class AdminSettingsScreen extends StatefulWidget {
  @override
  _AdminSettingsScreenState createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  bool _notificationsEnabled = true;
  bool _emailAlerts = true;
  bool _smsAlerts = false;
  double _commissionRate = 15.0;
  String _selectedCurrency = 'USD';
  String _selectedLanguage = 'English';

  // Responsive helper methods
  double _getResponsiveSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return size * 1.2; // Large screens
    if (width > 800) return size; // Medium screens
    return size * 0.9; // Small screens
  }

  double _getFontSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return size * 1.1;
    if (width > 800) return size;
    return size * 0.9;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLargeScreen = screenWidth > 1200;
    final isMediumScreen = screenWidth > 800;

    return Container(
      padding: EdgeInsets.all(_getResponsiveSize(context, 20)),
      color: Colors.grey[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'Admin Settings',
            style: TextStyle(
              fontSize: _getFontSize(context, 22),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: _getResponsiveSize(context, 20)),

          // Settings Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // General Settings
                  _buildSettingsSection(
                    context,
                    'General Settings',
                    Icons.settings,
                    [
                      _buildSettingItem(
                        context,
                        'Platform Name',
                        'Wood Service Marketplace',
                        Icons.business,
                        onTap: () => _showEditDialog(
                          context,
                          'Platform Name',
                          'Wood Service Marketplace',
                        ),
                      ),
                      _buildSettingItem(
                        context,
                        'Commission Rate',
                        '${_commissionRate.toStringAsFixed(1)}%',
                        Icons.percent,
                        onTap: () => _showCommissionDialog(context),
                      ),
                      _buildSettingItem(
                        context,
                        'Default Currency',
                        _selectedCurrency,
                        Icons.currency_exchange,
                        onTap: () => _showCurrencyDialog(context),
                      ),
                      _buildSettingItem(
                        context,
                        'Language',
                        _selectedLanguage,
                        Icons.language,
                        onTap: () => _showLanguageDialog(context),
                      ),
                    ],
                  ),
                  SizedBox(height: _getResponsiveSize(context, 24)),

                  // Notification Settings
                  _buildSettingsSection(
                    context,
                    'Notifications',
                    Icons.notifications,
                    [
                      _buildSwitchSetting(
                        context,
                        'Push Notifications',
                        'Receive push notifications for important events',
                        _notificationsEnabled,
                        (value) =>
                            setState(() => _notificationsEnabled = value),
                      ),
                      _buildSwitchSetting(
                        context,
                        'Email Alerts',
                        'Receive email notifications for admin activities',
                        _emailAlerts,
                        (value) => setState(() => _emailAlerts = value),
                      ),
                      _buildSwitchSetting(
                        context,
                        'SMS Alerts',
                        'Receive SMS notifications for critical issues',
                        _smsAlerts,
                        (value) => setState(() => _smsAlerts = value),
                      ),
                    ],
                  ),
                  SizedBox(height: _getResponsiveSize(context, 24)),

                  // Security Settings
                  _buildSettingsSection(context, 'Security', Icons.security, [
                    _buildSettingItem(
                      context,
                      'Change Password',
                      'Last changed 30 days ago',
                      Icons.lock,
                      onTap: () => _showPasswordDialog(context),
                    ),
                    _buildSettingItem(
                      context,
                      'Two-Factor Authentication',
                      'Disabled',
                      Icons.phone_android,
                      onTap: () => _show2FADialog(context),
                    ),
                    _buildSettingItem(
                      context,
                      'Session Timeout',
                      '30 minutes',
                      Icons.timer,
                      onTap: () => _showTimeoutDialog(context),
                    ),
                  ]),
                  SizedBox(height: _getResponsiveSize(context, 24)),

                  // System Settings
                  _buildSettingsSection(context, 'System', Icons.build, [
                    _buildSettingItem(
                      context,
                      'Backup & Restore',
                      'Last backup: Today, 02:00 AM',
                      Icons.backup,
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      context,
                      'Clear Cache',
                      'Current cache: 245 MB',
                      Icons.cleaning_services,
                      onTap: () => _clearCache(context),
                    ),
                    _buildSettingItem(
                      context,
                      'System Logs',
                      'View system activity and error logs',
                      Icons.assignment,
                      onTap: () {},
                    ),
                  ]),
                  SizedBox(height: _getResponsiveSize(context, 40)),

                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _saveSettings(context),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: _getResponsiveSize(context, 16),
                        ),
                        backgroundColor: Colors.blue,
                      ),
                      child: Text(
                        'Save Settings',
                        style: TextStyle(
                          fontSize: _getFontSize(context, 16),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(
    BuildContext context,
    String title,
    IconData icon,
    List<Widget> children,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_getResponsiveSize(context, 12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: EdgeInsets.all(_getResponsiveSize(context, 16)),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.blue, size: _getFontSize(context, 20)),
                SizedBox(width: _getResponsiveSize(context, 12)),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: _getFontSize(context, 18),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Section Content
          ...children,
        ],
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(_getResponsiveSize(context, 8)),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(_getResponsiveSize(context, 8)),
        ),
        child: Icon(icon, color: Colors.blue, size: _getFontSize(context, 18)),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: _getFontSize(context, 14),
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: _getFontSize(context, 12),
          color: Colors.grey[600],
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: _getFontSize(context, 16),
        color: Colors.grey,
      ),
      onTap: onTap,
    );
  }

  Widget _buildSwitchSetting(
    BuildContext context,
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(_getResponsiveSize(context, 8)),
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.1),
          borderRadius: BorderRadius.circular(_getResponsiveSize(context, 8)),
        ),
        child: Icon(
          Icons.notifications,
          color: Colors.green,
          size: _getFontSize(context, 18),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: _getFontSize(context, 14),
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: _getFontSize(context, 12),
          color: Colors.grey[600],
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.green,
      ),
    );
  }

  void _showEditDialog(
    BuildContext context,
    String title,
    String currentValue,
  ) {
    TextEditingController controller = TextEditingController(
      text: currentValue,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Edit $title',
          style: TextStyle(fontSize: _getFontSize(context, 16)),
        ),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: title,
            border: const OutlineInputBorder(),
          ),
          style: TextStyle(fontSize: _getFontSize(context, 14)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // Save logic here
              Navigator.pop(context);
            },
            child: Text(
              'Save',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
        ],
      ),
    );
  }

  void _showCommissionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(
            'Set Commission Rate',
            style: TextStyle(fontSize: _getFontSize(context, 16)),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${_commissionRate.toStringAsFixed(1)}%',
                style: TextStyle(
                  fontSize: _getFontSize(context, 24),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: _getResponsiveSize(context, 16)),
              Slider(
                value: _commissionRate,
                min: 0,
                max: 30,
                divisions: 30,
                onChanged: (value) => setState(() => _commissionRate = value),
              ),
              SizedBox(height: _getResponsiveSize(context, 8)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '0%',
                    style: TextStyle(fontSize: _getFontSize(context, 12)),
                  ),
                  Text(
                    '30%',
                    style: TextStyle(fontSize: _getFontSize(context, 12)),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(fontSize: _getFontSize(context, 14)),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {});
                Navigator.pop(context);
              },
              child: Text(
                'Apply',
                style: TextStyle(fontSize: _getFontSize(context, 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCurrencyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Select Currency',
          style: TextStyle(fontSize: _getFontSize(context, 16)),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: ['USD', 'EUR', 'GBP', 'INR', 'CAD', 'AUD']
                .map(
                  (currency) => ListTile(
                    title: Text(
                      currency,
                      style: TextStyle(fontSize: _getFontSize(context, 14)),
                    ),
                    trailing: _selectedCurrency == currency
                        ? Icon(Icons.check, color: Colors.blue)
                        : null,
                    onTap: () {
                      setState(() => _selectedCurrency = currency);
                      Navigator.pop(context);
                    },
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Select Language',
          style: TextStyle(fontSize: _getFontSize(context, 16)),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children:
                ['English', 'Spanish', 'French', 'German', 'Chinese', 'Arabic']
                    .map(
                      (language) => ListTile(
                        title: Text(
                          language,
                          style: TextStyle(fontSize: _getFontSize(context, 14)),
                        ),
                        trailing: _selectedLanguage == language
                            ? Icon(Icons.check, color: Colors.blue)
                            : null,
                        onTap: () {
                          setState(() => _selectedLanguage = language);
                          Navigator.pop(context);
                        },
                      ),
                    )
                    .toList(),
          ),
        ),
      ),
    );
  }

  void _showPasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Change Password',
          style: TextStyle(fontSize: _getFontSize(context, 16)),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Current Password',
                border: OutlineInputBorder(),
              ),
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
            SizedBox(height: _getResponsiveSize(context, 12)),
            TextField(
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'New Password',
                border: OutlineInputBorder(),
              ),
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
            SizedBox(height: _getResponsiveSize(context, 12)),
            TextField(
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Confirm New Password',
                border: OutlineInputBorder(),
              ),
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Update',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
        ],
      ),
    );
  }

  void _show2FADialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Two-Factor Authentication',
          style: TextStyle(fontSize: _getFontSize(context, 16)),
        ),
        content: Text(
          'Enable two-factor authentication for enhanced security?',
          style: TextStyle(fontSize: _getFontSize(context, 14)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Enable',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
        ],
      ),
    );
  }

  void _showTimeoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Session Timeout',
          style: TextStyle(fontSize: _getFontSize(context, 16)),
        ),
        content: Text(
          'Set automatic logout after period of inactivity',
          style: TextStyle(fontSize: _getFontSize(context, 14)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Set',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
        ],
      ),
    );
  }

  void _clearCache(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Clear Cache',
          style: TextStyle(fontSize: _getFontSize(context, 16)),
        ),
        content: Text(
          'Are you sure you want to clear all cached data?',
          style: TextStyle(fontSize: _getFontSize(context, 14)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // Clear cache logic
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Cache cleared successfully',
                    style: TextStyle(fontSize: _getFontSize(context, 14)),
                  ),
                ),
              );
            },
            child: Text(
              'Clear',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
        ],
      ),
    );
  }

  void _saveSettings(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Settings saved successfully',
          style: TextStyle(fontSize: _getFontSize(context, 14)),
        ),
        backgroundColor: Colors.green,
      ),
    );
  }
}
