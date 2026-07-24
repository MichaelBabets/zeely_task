import 'package:flutter/material.dart';

import 'package:zeely_task/core/theme/app_colors.dart';
import 'package:zeely_task/core/theme/app_text_styles.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/l10n/gen/app_localizations.dart';

class AvatarCard extends StatelessWidget {
  const AvatarCard({required this.avatar, super.key});

  final Avatar avatar;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String genderLabel = switch (avatar.gender) {
      Gender.male => l10n.genderMale,
      Gender.female => l10n.genderFemale,
    };

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Image.asset(avatar.imagePath, fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: <double>[0.6, 1],
                colors: <Color>[
                  AppColors.cardScrimTop,
                  AppColors.cardScrimBottom,
                ],
              ),
            ),
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  avatar.name,
                  style: AppTextStyles.cardName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  l10n.avatarCardSubtitle(genderLabel, avatar.age),
                  style: AppTextStyles.cardSubtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
