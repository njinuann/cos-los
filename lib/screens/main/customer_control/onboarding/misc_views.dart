import 'package:flutter/material.dart';
import 'data.dart';

class StepDots extends StatefulWidget{
  final int current; // 1-based
  final int total;
  const StepDots({required this.current, required this.total});
  
  @override
  State<StatefulWidget> createState() {
    print("StepDot At: ${current}");
    return _StepDotsState();
  }

}
class _StepDotsState extends State<StepDots> {
  /*int current; // 1-based
  int total;
  _StepDotsState({required this.current, required this.total});*/

  @override
    void setState(VoidCallback fn) {
      // TODO: implement setState

    }
  @override
  Widget build(BuildContext context) {
    const size = 20.0;
    final children = <Widget>[];
    print("Current AT: ${widget.current}");
    for (var i = 0; i <= widget.total; i++) {
      final done = i < widget.current;
      final active = i == widget.current;
      print("Current State: ${i} - ${active}");
      final form_index = i;
      children.add(
        InkWell(
          onTap: () => {
            print("ACTIVE FORM: ${form_index} -> ${active}"),
            /*
            setState(()=>{
              current = i
            })*/
          },
          child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: active ? size + 6 : size,
          height: active ? size + 6 : size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: done
                ? Colors.white
                : active
                    ? AppColors.navy
                    : Colors.transparent,
            border: Border.all(
              color: done || active ? Colors.white : Colors.white54,
              width: active ? 2.5 : 1.5,
            ),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: Colors.white.withOpacity(.35),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: done
              ? const Icon(Icons.check, size: 13, color: AppColors.blue)
              : active
                  ? Text('$i',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w800))
                  : null,
        ),
        )
        ,
      );

      if (i < widget.total) {
        children.add(
          Expanded(
            child: Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              color: i < widget.current ? Colors.white : Colors.white30,
            ),
          ),
        );
      }
    }

    return Row(children: children);
  }
}
