import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postmark/features/links/links.dart';

/// Where links go in a test.
final testLinksProvider = Provider<SampleLinks>((_) => SampleLinks());

class SampleLinks implements LinkOpener {
  final opened = <Uri>[];
  int rated = 0;

  /// Whether the phone has an app for the link.
  bool works = true;

  @override
  Future<bool> open(Uri link) async {
    if (works) opened.add(link);
    return works;
  }

  @override
  Future<bool> rate() async {
    if (works) rated++;
    return works;
  }
}
