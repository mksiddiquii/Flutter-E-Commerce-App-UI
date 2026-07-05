import 'package:flutter/material.dart';

/// Clips a shape whose top edge is a smooth arch: it dips down to
/// [bumpHeight] at the left/right edges and rises up to the very top
/// (y = 0) at the horizontal center — the "hill" transition seen
/// between the orange card and the white content panel in the mock.
class ArchTopClipper extends CustomClipper<Path> {
  const ArchTopClipper({this.bumpHeight = 46});

  final double bumpHeight;

  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, bumpHeight);
    // Quadratic Bézier curves are pulled toward the control point but
    // don't pass through it, so the control point must overshoot
    // (negative) for the curve's actual peak to reach y = 0 at the
    // horizontal center.
    path.quadraticBezierTo(size.width * 0.5, -bumpHeight, size.width, bumpHeight);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
