part of '../domain.dart';

extension StringExtensions on String {
  String get lastSegment {
    final segments = split('/');
    return segments.isNotEmpty ? segments.last : '';
  }
}