import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:alice_tutorial/src/providers/user_provider.dart';
import 'package:alice_tutorial/src/screens/user_form_screen.dart';
import 'package:alice_tutorial/src/widgets/user_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _inited = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_inited) {
      final prov = Provider.of<UserProvider>(context, listen: false);
      prov.loadUsers();
      _inited = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          // IconButton(onPressed: alice.showInspector, icon: Icon(Icons.wifi)),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => prov.loadUsers(),
          ),
        ],
      ),
      body: prov.loading
          ? const Center(child: CircularProgressIndicator())
          : prov.error != null
          ? Center(child: Text('Error: ${prov.error}'))
          : RefreshIndicator(
              onRefresh: prov.loadUsers,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: prov.users.length,
                itemBuilder: (context, index) {
                  final user = prov.users[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Slidable(
                      key: ValueKey(user.id ?? index),
                      endActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (_) async {
                              final confirmed = await showDialog<bool>(
                                context: context,
                                builder: (c) => AlertDialog(
                                  title: const Text('Delete user'),
                                  content: Text('Delete ${user.name}?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.of(c).pop(false),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.of(c).pop(true),
                                      child: const Text('Delete'),
                                    ),
                                  ],
                                ),
                              );
                              if (confirmed == true && user.id != null) {
                                await prov.deleteUser(user.id!);
                              }
                            },
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            icon: Icons.delete,
                            label: 'Delete',
                          ),
                        ],
                      ),
                      startActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (_) {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      UserFormScreen(user: prov.users[index]),
                                ),
                              );
                            },
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            icon: Icons.edit,
                            label: 'Edit',
                          ),
                        ],
                      ),
                      child: UserCard(user: user),
                    ),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const UserFormScreen())),
        child: const Icon(Icons.add),
      ),
    );
  }
}
