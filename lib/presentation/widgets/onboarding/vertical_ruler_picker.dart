import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class VerticalRulerPicker extends StatefulWidget {
  final int minValue;
  final int maxValue;
  final int initialValue;
  final Function(int) onValueChanged;

  const VerticalRulerPicker({
    super.key,
    required this.minValue,
    required this.maxValue,
    required this.initialValue,
    required this.onValueChanged,
  });

  @override
  State<VerticalRulerPicker> createState() => _VerticalRulerPickerState();
}

class _VerticalRulerPickerState extends State<VerticalRulerPicker> {
  late ScrollController _scrollController;
  late int _currentValue;
  final double _itemHeight = 20.0;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
    _scrollController = ScrollController(
      initialScrollOffset: (widget.maxValue - _currentValue) * _itemHeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerRight,
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollUpdateNotification) {
              final offset = _scrollController.offset;
              final value = widget.maxValue - (offset / _itemHeight).round();
              if (value != _currentValue && value >= widget.minValue && value <= widget.maxValue) {
                setState(() {
                  _currentValue = value;
                });
                widget.onValueChanged(_currentValue);
                HapticFeedback.selectionClick();
              }
            }
            return true;
          },
          child: ListView.builder(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            itemCount: (widget.maxValue - widget.minValue) + 1 + 20, // Add padding
            itemBuilder: (context, index) {
              final value = widget.maxValue - index + 10; // Offset for center alignment
              
              if (value > widget.maxValue || value < widget.minValue) {
                return SizedBox(height: _itemHeight);
              }

              final isMajor = value % 5 == 0;
              final isSelected = value == _currentValue;

              return Container(
                height: _itemHeight,
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (isMajor)
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Text(
                          value.toString(),
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.white38,
                            fontSize: isSelected ? 16 : 12,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    Container(
                      width: isMajor ? 30 : 15,
                      height: 2,
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF3B82F6) : Colors.white10,
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        // Selection Indicator Line
        IgnorePointer(
          child: Container(
            width: 80,
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF3B82F6).withOpacity(0),
                  const Color(0xFF3B82F6),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
