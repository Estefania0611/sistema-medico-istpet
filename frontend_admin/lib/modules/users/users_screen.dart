import 'package:flutter/material.dart' hide SearchBar;
import 'package:provider/provider.dart';
import '../../shared/models/user.dart';
import '../../shared/services/user_service.dart';
import '../../shared/widgets/search_bar.dart';
import '../../shared/widgets/user_tile.dart';
import 'user_detail_screen.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  String _searchQuery = '';
  String _filterType = 'all';

  @override
  Widget build(BuildContext context) {
    final userService = Provider.of<UserService>(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SearchBar(
            onChanged: (value) => setState(() => _searchQuery = value),
            hintText: 'Buscar usuarios...',
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: DropdownButton<String>(
            value: _filterType,
            items: const [
              DropdownMenuItem(value: 'all', child: Text('Todos')),
              DropdownMenuItem(value: 'student', child: Text('Estudiantes')),
              DropdownMenuItem(value: 'doctor', child: Text('Médicos')),
              DropdownMenuItem(value: 'admin', child: Text('Administradores')),
            ],
            onChanged: (value) => setState(() => _filterType = value!),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<User>>(
            future: userService.getUsers(
              searchQuery: _searchQuery,
              userType: _filterType,
            ),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final users = snapshot.data ?? [];

              return ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return UserTile(
                    user: user,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => UserDetailScreen(user: user),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}