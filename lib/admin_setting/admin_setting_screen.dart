import 'package:flutter/material.dart';

class AdminSettingsScreen extends StatefulWidget {
  @override
  _AdminSettingsScreenState createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  double _commissionRate = 15.0;
  String _selectedCurrency = 'USD';
  String _adminEmail = 'admin@woodservice.com';
  String _supportEmail = 'support@woodservice.com';

  // Responsive helper methods
  double _getResponsiveSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return size * 1.2;
    if (width > 800) return size;
    return size * 0.9;
  }

  double _getFontSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return size * 1.1;
    if (width > 800) return size;
    return size * 0.9;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_getResponsiveSize(context, 24)),
      color: Colors.grey[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with icon
          Row(
            children: [
              Icon(
                Icons.settings,
                color: Colors.blue,
                size: _getFontSize(context, 28),
              ),
              SizedBox(width: _getResponsiveSize(context, 12)),
              Text(
                'Admin Settings',
                style: TextStyle(
                  fontSize: _getFontSize(context, 24),
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
              ),
            ],
          ),
          SizedBox(height: _getResponsiveSize(context, 8)),
          Text(
            'Manage your platform configuration',
            style: TextStyle(
              fontSize: _getFontSize(context, 14),
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: _getResponsiveSize(context, 24)),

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
                        'Admin Email',
                        _adminEmail,
                        Icons.email,
                        onTap: () => _showEditDialog(
                          context,
                          'Admin Email',
                          _adminEmail,
                          (value) => setState(() => _adminEmail = value),
                        ),
                      ),
                      _buildSettingItem(
                        context,
                        'Support Email',
                        _supportEmail,
                        Icons.support_agent,
                        onTap: () => _showEditDialog(
                          context,
                          'Support Email',
                          _supportEmail,
                          (value) => setState(() => _supportEmail = value),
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
                        'Change Password',
                        'Last changed 30 days ago',
                        Icons.lock,
                        onTap: () => _showPasswordDialog(context),
                      ),
                    ],
                  ),
                  SizedBox(height: _getResponsiveSize(context, 32)),

                  // Save Button
                  Container(
                    width: double.infinity,
                    height: _getResponsiveSize(context, 54),
                    child: ElevatedButton(
                      onPressed: () => _saveSettings(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      child: Text(
                        'Save Settings',
                        style: TextStyle(
                          fontSize: _getFontSize(context, 16),
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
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
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: EdgeInsets.all(_getResponsiveSize(context, 20)),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.05),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              border: Border(
                bottom: BorderSide(color: Colors.blue.withOpacity(0.1)),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(_getResponsiveSize(context, 10)),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: Colors.blue,
                    size: _getFontSize(context, 22),
                  ),
                ),
                SizedBox(width: _getResponsiveSize(context, 12)),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: _getFontSize(context, 18),
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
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
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[100]!)),
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(_getResponsiveSize(context, 10)),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: Colors.blue,
            size: _getFontSize(context, 20),
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: _getFontSize(context, 15),
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: _getFontSize(context, 13),
            color: Colors.blue[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Container(
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.edit,
            size: _getFontSize(context, 16),
            color: Colors.blue,
          ),
        ),
        onTap: onTap,
      ),
    );
  }

  void _showEditDialog(
    BuildContext context,
    String title,
    String currentValue, [
    Function(String)? onSave,
  ]) {
    TextEditingController controller = TextEditingController(
      text: currentValue,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Edit $title',
          style: TextStyle(
            fontSize: _getFontSize(context, 18),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: title,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.grey[50],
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
              if (onSave != null) {
                onSave(controller.text);
              }
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Set Commission Rate',
            style: TextStyle(
              fontSize: _getFontSize(context, 18),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${_commissionRate.toStringAsFixed(1)}%',
                  style: TextStyle(
                    fontSize: _getFontSize(context, 28),
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
              SizedBox(height: _getResponsiveSize(context, 20)),
              Slider(
                value: _commissionRate,
                min: 0,
                max: 30,
                divisions: 30,
                activeColor: Colors.blue,
                onChanged: (value) => setState(() => _commissionRate = value),
              ),
              SizedBox(height: _getResponsiveSize(context, 8)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '0%',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    '30%',
                    style: TextStyle(
                      fontSize: _getFontSize(context, 12),
                      color: Colors.grey,
                    ),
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
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Select Currency',
          style: TextStyle(
            fontSize: _getFontSize(context, 18),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: ['USD', 'EUR', 'GBP', 'INR', 'CAD', 'AUD']
                .map(
                  (currency) => ListTile(
                    leading: Icon(Icons.money, color: Colors.green),
                    title: Text(
                      currency,
                      style: TextStyle(fontSize: _getFontSize(context, 14)),
                    ),
                    trailing: _selectedCurrency == currency
                        ? Icon(Icons.check_circle, color: Colors.green)
                        : Icon(
                            Icons.radio_button_unchecked,
                            color: Colors.grey,
                          ),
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

  void _showPasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Change Password',
          style: TextStyle(
            fontSize: _getFontSize(context, 18),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPasswordField('Current Password', Icons.lock),
            SizedBox(height: _getResponsiveSize(context, 12)),
            _buildPasswordField('New Password', Icons.lock_outline),
            SizedBox(height: _getResponsiveSize(context, 12)),
            _buildPasswordField('Confirm New Password', Icons.lock_reset),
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
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text(
              'Update',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField(String label, IconData icon) {
    return TextField(
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      style: TextStyle(fontSize: _getFontSize(context, 14)),
    );
  }

  void _saveSettings(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Settings saved successfully!',
              style: TextStyle(fontSize: _getFontSize(context, 14)),
            ),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
