import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoginSkeletonLoading extends StatelessWidget {
  const LoginSkeletonLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF0F0A18),
                Color(0xFF140D22),
                Color(0xFF0C0813),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),

        
        SizedBox(
          height: size.height * 0.38,
          width: double.infinity,
          child: Shimmer.fromColors(
            baseColor: const Color(0xFF221733),
            highlightColor: const Color(0xFF34224D),
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF2A1E3D),
                    Color(0xFF1C132B),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
        ),

        
        Positioned(
          top: size.height * 0.32,
          left: 0,
          right: 0,
          child: ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(40)),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
              child: Container(
                height: size.height,
                padding: const EdgeInsets.symmetric(
                    horizontal: 24, vertical: 36),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(40),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF1B1028).withOpacity(0.85),
                      const Color(0xFF120C1C).withOpacity(0.95),
                      const Color(0xFF0C0813),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.08),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFB379DF).withOpacity(0.15),
                      blurRadius: 40,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Shimmer.fromColors(
                  baseColor: const Color(0xFF2A1E3D),
                  highlightColor: const Color(0xFF3B2A55),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      _shimmerBox(height: 38, width: size.width * 0.5),
                      const SizedBox(height: 12),

                      
                      _shimmerBox(height: 18, width: size.width * 0.7),

                      const SizedBox(height: 40),

                      
                      _shimmerBox(height: 60),

                      const SizedBox(height: 18),

                      
                      _shimmerBox(height: 60),

                      const SizedBox(height: 14),

                      
                      Align(
                        alignment: Alignment.centerRight,
                        child: _shimmerBox(height: 16, width: 120),
                      ),

                      const SizedBox(height: 30),

                      
                      _shimmerBox(height: 58),

                      const SizedBox(height: 30),

                      
                      _shimmerBox(height: 14, width: size.width * 0.4),
                      const SizedBox(height: 10),
                      _shimmerBox(height: 14, width: size.width * 0.6),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _shimmerBox({
    double height = 50,
    double width = double.infinity,
  }) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
    );
  }
}