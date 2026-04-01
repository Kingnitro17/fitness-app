import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HorizontalRulerPicker extends StatefulWidget {
  final int minValue;
  final int maxValue;
  final int initialValue;
  final Function(int) onValueChanged;

  const HorizontalRulerPicker({
    super.key,
    required this.minValue,
    required this.maxValue,
    required this.initialValue,
    required this.onValueChanged,
  });

  @override
  State<HorizontalRulerPicker> createState() => _HorizontalRulerPickerState();
}

class _HorizontalRulerPickerState extends State<HorizontalRulerPicker> {
  late ScrollController _scrollController;
  late int _currentValue;
  final double _itemWidth = 20.0;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
    _scrollController = ScrollController(
      initialScrollOffset: (_currentValue - widget.minValue) * _itemWidth,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollUpdateNotification) {
              final offset = _scrollController.offset;
              final value = widget.minValue + (offset / _itemWidth).round();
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
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: (widget.maxValue - widget.minValue) + 1 + 20,
            itemBuilder: (context, index) {
              final value = widget.minValue + index - 10;
              
              if (value > widget.maxValue || value < widget.minValue) {
                return SizedBox(width: _itemWidth);
              }

              final isMajor = value % 5 == 0;
              final isSelected = value == _currentValue;

              return Container(
                width: _itemWidth,
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (isMajor)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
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
                      width: 2,
                      height: isMajor ? 30 : 15,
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
        IgnorePointer(
          child: Container(
            width: 2,
            height: 80,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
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
