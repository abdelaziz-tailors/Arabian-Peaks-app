import 'package:flutter/material.dart';
import '../../../localization/language_constrants.dart';
import '../../../utils/custom_themes.dart';


class ShowMoreTextWidget extends StatefulWidget {
  final String text;
  final int maxLines;

  const ShowMoreTextWidget({
    super.key,
    required this.text,
    this.maxLines = 3,
  });

  @override
  State<ShowMoreTextWidget> createState() => _ShowMoreTextWidgetState();
}

class _ShowMoreTextWidgetState extends State<ShowMoreTextWidget> {
  bool _isExpanded = false;
  bool _isOverflowing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkOverflow());
  }

  void _checkOverflow() {
    final textPainter = TextPainter(
      text: TextSpan(
        text: widget.text,
        style: TextStyles().getTitleStyle().copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w300,
        ),
      ),
      maxLines: widget.maxLines,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(maxWidth: MediaQuery.of(context).size.width);
    setState(() {
      _isOverflowing = textPainter.didExceedMaxLines;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: _isExpanded ? null : widget.maxLines,
          overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: TextStyles().getTitleStyle().copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w300,
          ),
        ),
        if (_isOverflowing)
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Text(
              _isExpanded ? '${getTranslated('show_less', context)}' : '${getTranslated('show_more', context)}',
              style: TextStyles().getTitleStyle().copyWith(
                color: const Color(0xff146AA1),
                fontWeight: FontWeight.w400,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }
}
