import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ProfileScreen extends StatelessWidget {
  final UserModel user;

  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'User Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Avatar with glowing shadow depending on theme
            Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: isDark ? Colors.indigo.withOpacity(0.3) : Colors.indigo.withOpacity(0.2),
                      blurRadius: 25,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: CircleAvatar(
                  radius: 70,
                  backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.indigo.withOpacity(0.1),
                  backgroundImage: NetworkImage(user.avatarUrl),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              user.name,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '@${user.username}',
              style: TextStyle(
                fontSize: 16,
                color: isDark ? Colors.indigo[300] : Colors.indigo[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildInfoCard(
                    context: context,
                    icon: Icons.email_outlined,
                    title: 'Email Address',
                    value: user.email,
                    iconColor: isDark ? Colors.orange[300]! : Colors.orange,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    context: context,
                    icon: Icons.phone_outlined,
                    title: 'Phone Number',
                    value: user.phone,
                    iconColor: isDark ? Colors.green[300]! : Colors.green,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    context: context,
                    icon: Icons.business_outlined,
                    title: 'Company Name',
                    value: user.companyName,
                    iconColor: isDark ? Colors.blue[300]! : Colors.blue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // Adapts to theme!
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.transparent,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.3) : Colors.grey.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: TextStyle(fontSize: 12, color: isDark ? Colors.grey[400] : Colors.grey[500]),
        ),
        subtitle: Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}