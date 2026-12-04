
import 'package:flutter/cupertino.dart';

class AppLifecycleObserver extends StatefulWidget {
  final Widget child;
  const AppLifecycleObserver({super.key, required this.child});

  @override
  State<AppLifecycleObserver> createState() => _AppLifecycleObserverState();
}

class _AppLifecycleObserverState extends State<AppLifecycleObserver> with WidgetsBindingObserver {
  @override
  void initState(){
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose(){
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // void didChangeAppLifeCycleState(AppLifecycleState state){
  //   if(state == AppLifecycleState.paused || state == AppLifecycleState.detached){
  //   //   Save data by calling the provider responsible
  //   //   Provider.of<IndividualProvider>(context, listen: false).saveData();
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
