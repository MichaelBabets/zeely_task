import 'package:flutter/material.dart';

import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/avatar_card.dart';

class AvatarGrid extends StatelessWidget {
  const AvatarGrid({required this.avatars, super.key});

  final List<Avatar> avatars;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 112 / 152,
        ),
        delegate: SliverChildBuilderDelegate(
          (BuildContext context, int index) => AvatarCard(avatar: avatars[index]),
          childCount: avatars.length,
        ),
      ),
    );
  }
}
