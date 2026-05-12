import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:alice_tutorial/src/models/user_model.dart';

class UserCard extends StatelessWidget {
  final User user;
  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final avatarUrl = 'https://i.pravatar.cc/150?u=${user.id ?? user.email}';
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: avatarUrl,
            width: 52,
            height: 52,
            fit: BoxFit.cover,
            placeholder: (c, s) => Container(color: Colors.grey[200]),
            errorWidget: (c, s, e) => Container(
              color: Colors.grey[300],
              child: const Icon(Icons.person),
            ),
          ),
        ),
        title: Text(user.name),
        subtitle: Text(user.email),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
