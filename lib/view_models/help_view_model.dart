import 'package:flutter/foundation.dart';

import '../models/player.dart';
import '../data/repositories/ember_repository.dart';

/// Report a problem, My reports, Send feedback, Open play and the walk-in
/// queue board.
class HelpViewModel extends ChangeNotifier {
  HelpViewModel(this._repo);
  final EmberRepository _repo;

  /// Ember's GCash/Maya/bank details for paying an open play fee.
  PaymentAccounts get accounts => _repo.accounts;

  List<MyReport> reports = const [];
  List<OpenPlaySlot> openPlays = const [];
  List<MyOpenPlayJoin> myJoins = const [];
  List<QueueSpot> queue = const [];
  bool loading = false;
  String? error;

  Future<void> loadReports() => _load(() async => reports = await _repo.myReports());

  Future<void> loadOpenPlay() => _load(() async {
        final r = await Future.wait([_repo.openPlays(), _repo.myOpenPlayJoins()]);
        openPlays = r[0] as List<OpenPlaySlot>;
        myJoins = r[1] as List<MyOpenPlayJoin>;
      });

  Future<void> loadQueue() async {
    try {
      queue = await _repo.queue();
      notifyListeners();
    } catch (_) {
      // The queue board is a nice-to-have on Home; keep the last list.
    }
  }

  Future<String?> sendReport({required String category, required String message, String? bookingId, String? photo}) =>
      _act(() async {
        await _repo.sendReport(category: category, message: message, bookingId: bookingId, photo: photo);
        reports = await _repo.myReports();
      });

  Future<String?> sendFeedback({required int rating, required List<String> tags, String? message}) =>
      _act(() => _repo.sendFeedback(rating: rating, tags: tags, message: message));

  Future<String?> joinOpenPlay(OpenPlaySlot o, {required int heads, required String method, required String receipt}) =>
      _act(() async {
        final ok = await _repo.joinOpenPlay(o, heads: heads, method: method, receiptBase64: receipt);
        if (!ok) throw StateError('Sorry, that session just filled up. Pick another one.');
        final r = await Future.wait([_repo.openPlays(), _repo.myOpenPlayJoins()]);
        openPlays = r[0] as List<OpenPlaySlot>;
        myJoins = r[1] as List<MyOpenPlayJoin>;
      });

  Future<String?> _act(Future<void> Function() run) async {
    try {
      await run();
      notifyListeners();
      return null;
    } on StateError catch (e) {
      return e.message;
    } catch (e) {
      return '$e';
    }
  }

  Future<void> _load(Future<void> Function() run) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      await run();
    } catch (e) {
      error = '$e';
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
