import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:zeely_task/core/theme/app_colors.dart';
import 'package:zeely_task/core/theme/app_text_styles.dart';
import 'package:zeely_task/l10n/gen/app_localizations.dart';

/// A single selectable option inside a [FilterBottomSheet], e.g. "Women" for
/// the Gender sheet or "Adults" / "25–39" for the Age sheet.
class FilterOption<T> {
  const FilterOption({required this.value, required this.title, this.subtitle});

  final T value;
  final String title;
  final String? subtitle;
}

/// Opens the Gender / Age / Pose bottom sheet. Selection is staged locally
/// and only committed to [onSave] when the user taps Save, matching the
/// Figma design (each sheet has its own Save button).
Future<void> showFilterBottomSheet<T>({
  required BuildContext context,
  required String title,
  required List<FilterOption<T>> options,
  required Set<T> initiallySelected,
  required ValueChanged<Set<T>> onSave,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext sheetContext) {
      return _FilterBottomSheetContent<T>(
        title: title,
        options: options,
        initiallySelected: initiallySelected,
        onSave: onSave,
      );
    },
  );
}

class _FilterBottomSheetContent<T> extends StatefulWidget {
  const _FilterBottomSheetContent({
    required this.title,
    required this.options,
    required this.initiallySelected,
    required this.onSave,
  });

  final String title;
  final List<FilterOption<T>> options;
  final Set<T> initiallySelected;
  final ValueChanged<Set<T>> onSave;

  @override
  State<_FilterBottomSheetContent<T>> createState() =>
      _FilterBottomSheetContentState<T>();
}

class _FilterBottomSheetContentState<T>
    extends State<_FilterBottomSheetContent<T>> {
  late final Set<T> _selected = Set<T>.of(widget.initiallySelected);

  void _toggle(T value) {
    setState(() {
      if (!_selected.remove(value)) {
        _selected.add(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return SafeArea(
      top: false,
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 34),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  // The IconButton below carries its own internal padding,
                  // so a smaller right inset here (vs. the 20px used by the
                  // options/button below) keeps its visible glyph from
                  // sitting further from the edge than the rest of the
                  // content.
                  padding: const EdgeInsets.only(left: 20, right: 10),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(widget.title, style: AppTextStyles.sheetTitle),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: SvgPicture.asset('assets/images/close.svg', width: 24),
                        tooltip: MaterialLocalizations.of(context)
                            .closeButtonTooltip,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      for (final FilterOption<T> option in widget.options)
                        _OptionRow<T>(
                          option: option,
                          selected: _selected.contains(option.value),
                          onTap: () => _toggle(option.value),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 62,
                    child: ElevatedButton(
                      onPressed: () {
                        widget.onSave(_selected);
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.ink,
                        shape: const StadiumBorder(),
                        elevation: 0,
                      ),
                      child: Text(
                        l10n.saveButton,
                        style: AppTextStyles.primaryButtonLabel,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionRow<T> extends StatelessWidget {
  const _OptionRow({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final FilterOption<T> option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(option.title, style: AppTextStyles.optionTitle),
                  if (option.subtitle != null)
                    Text(option.subtitle!, style: AppTextStyles.optionSubtitle),
                ],
              ),
            ),
            _Checkbox(selected: selected),
          ],
        ),
      ),
    );
  }
}

class _Checkbox extends StatelessWidget {
  const _Checkbox({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        color: selected ? AppColors.ink : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: selected ? AppColors.ink : const Color(0xFFC7C7C7),
          width: 1.5,
        ),
      ),
      child: selected
          ? Center(
              child: SvgPicture.asset('assets/images/checkbox_icon.svg', width: 10),
            )
          : null,
    );
  }
}
