import 'package:flutter/widgets.dart';
import 'package:mazilon/design_system/widgets/button.dart';

/// A [Button] as wide as its label, wrapping the label when space runs out.
///
/// [semanticLabel] is read instead of [label], for buttons that repeat in a
/// list and only make sense with the item's name.
class CompactButton extends StatelessWidget {
  const CompactButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ButtonVariant.secondary,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    button: true,
    enabled: onPressed != null,
    label: semanticLabel ?? label,
    onTap: onPressed,
    excludeSemantics: true,
    child: IntrinsicWidth(
      child: Button(
        label: label,
        variant: variant,
        fullWidth: false,
        onPressed: onPressed,
      ),
    ),
  );
}
