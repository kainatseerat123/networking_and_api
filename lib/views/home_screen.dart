import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../models/user_model.dart';
import '../viewmodels/theme_viewmodel.dart';
import '../viewmodels/user_viewmodel.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Theme Engine ko yahan read kiya
    final themeProvider = Provider.of<ThemeViewModel>(context);
    final isDark = themeProvider.isDarkMode(context);

    return Scaffold(
      // MAGIC FIX: Ab ye main.dart ke ThemeData se background color uthayega!
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: const Text(
          'Enterprise Devs',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          // ================= DAY / NIGHT THEME TOGGLE BUTTON =================
          IconButton(
            tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, anim) => RotationTransition(
                turns: child.key == const ValueKey('moon')
                    ? Tween<double>(begin: 0.75, end: 1).animate(anim)
                    : anim,
                child: ScaleTransition(scale: anim, child: child),
              ),
              child: isDark
                  ? const Icon(
                      Icons.light_mode,
                      key: ValueKey('sun'),
                      color: Colors.amber,
                      size: 26,
                    )
                  : const Icon(
                      Icons.dark_mode_rounded,
                      key: ValueKey('moon'),
                      color: Color(0xFF6366F1),
                      size: 26,
                    ),
            ),
            onPressed: () {
              themeProvider.toggleTheme();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: Column(
        children: [
          // ================= REAL-TIME SEARCH BAR =================
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: TextField(
              onChanged: (value) {
                // UI calls the ViewModel to filter data instantly
                context.read<UserViewModel>().searchUsers(value);
              },
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: InputDecoration(
                hintText: 'Search by name or email...',
                hintStyle: TextStyle(
                  color: isDark ? Colors.grey[500] : Colors.grey[400],
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: isDark ? Colors.indigo[300] : Colors.indigo,
                ),
                filled: true,
                fillColor: isDark ? const Color(0xFF1E293B) : Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                // Subtle shadow for search bar
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(
                    color: isDark
                        ? Colors.transparent
                        : Colors.grey.withOpacity(0.2),
                  ),
                ),
              ),
            ),
          ),

          // ================= USERS LIST (CONSUMER) =================
          Expanded(
            child: Consumer<UserViewModel>(
              builder: (context, userVM, child) {
                // STATE 1: LOADING (PREMIUM SHIMMER)
                if (userVM.isLoading) {
                  return _buildShimmerLoading(isDark);
                }
                // STATE 2: ERROR
                else if (userVM.errorMessage != null) {
                  return Center(
                    child: Text(
                      userVM.errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  );
                }
                // STATE 3: EMPTY SEARCH RESULT
                else if (userVM.users.isEmpty) {
                  return Center(
                    child: Text(
                      'No matching users found 🕵️',
                      style: TextStyle(
                        fontSize: 16,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                  );
                }

                // STATE 4: SUCCESS LIST
                return RefreshIndicator(
                  onRefresh: () => userVM.fetchUsers(),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: userVM.users.length,
                    itemBuilder: (context, index) {
                      final user = userVM.users[index];
                      return Card(
                        elevation: isDark ? 0 : 2,
                        margin: const EdgeInsets.only(bottom: 12),
                        color: Theme.of(context).cardColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(
                            color: isDark
                                ? Colors.white.withOpacity(0.05)
                                : Colors.transparent,
                          ),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: CircleAvatar(
                            radius: 26,
                            backgroundColor: isDark
                                ? Colors.indigo.withOpacity(0.2)
                                : Colors.indigo.withOpacity(0.1),
                            backgroundImage: NetworkImage(user.avatarUrl),
                          ),
                          title: Text(
                            user.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF0F172A),
                            ),
                          ),
                          subtitle: Text(
                            user.companyName,
                            style: TextStyle(
                              color: isDark
                                  ? Colors.grey[400]
                                  : Colors.grey[600],
                            ),
                          ),
                          trailing: Icon(
                            Icons.chevron_right,
                            color: isDark ? Colors.grey[600] : Colors.grey[400],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProfileScreen(user: user),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ================= HELPER: THEME-AWARE SHIMMER =================
  Widget _buildShimmerLoading(bool isDark) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
          highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
          child: Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                leading: const CircleAvatar(radius: 26),
                title: Container(height: 16, width: 120, color: Colors.white),
                subtitle: Container(height: 12, width: 80, color: Colors.white),
              ),
            ),
          ),
        );
      },
    );
  }
}
