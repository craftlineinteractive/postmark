import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postmark/data/draft_store.dart';

/// The draft in a test. A test can put its own store here.
final testDraftsProvider = Provider<DraftStore>((_) => MemoryDrafts());

class MemoryDrafts implements DraftStore {
  MemoryDrafts([this.saved]);

  SavedDraft? saved;
  int writes = 0;
  bool fails = false;
  Duration? delay;

  @override
  Future<SavedDraft?> load() async => saved;

  @override
  Future<void> save(SavedDraft draft) async {
    if (delay != null) await Future<void>.delayed(delay!);
    if (fails) throw StateError('full');
    writes++;
    saved = draft;
  }

  @override
  Future<void> clear() async => saved = null;
}
