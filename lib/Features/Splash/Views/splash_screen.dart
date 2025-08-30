import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../Shared/Function/Animated_navigator.dart';
import '../../../Shared/styles/color.dart';

import '../../../assets/assets.dart';
import '../../bottomNavigation/Views/Bottom_nav_bar_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _animation = Tween<double>(
      begin: 0,
      end: 55,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        animatedNaveAndReplaceAll(context, BottomNavigationBarScreen());
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                Transform.translate(
                  offset: Offset(_animation.value + 15, 0),
                  child: Opacity(
                    opacity: _animation.value > 20 ? 1 : 0, // fade-in effect
                    child: Image.asset(
                      Assets.of(context).images.rickandmortytext_png,
                      width: 90.w,
                    ),
                  ),
                ),
                // Logo
                Transform.translate(
                  offset: Offset(-_animation.value, 0),
                  child: Image.asset(
                    Assets.of(context).images.rickandmortyPhoto_png,
                    width: 150.w,
                    height: 150.w,
                  ),
                ),

                // Animated text
              ],
            );
          },
        ),
      ),
    );
  }
}
