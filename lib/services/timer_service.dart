import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import '../../utils/scrambler.dart';
enum TimerState { idle, inspecting, running, stopped }
class SolveRecord { Duration time; String scramble; SolveRecord(this.time, this.scramble); }
class TimerService extends ChangeNotifier {
  TimerState state = TimerState.idle;
  Duration elapsed = Duration.zero;
  Duration insLeft = Duration(seconds: 15);
  Timer? _t, _it;
  List<SolveRecord> history = [];
  String currentScramble = generateScramble();
  void startInspection() {
    if (state != TimerState.idle) return;
    state = TimerState.inspecting;
    insLeft = Duration(seconds: 15);
    _it = Timer.periodic(Duration(seconds: 1), (t) { insLeft -= Duration(seconds: 1); notifyListeners(); });
    notifyListeners();
  }
  void startRunning() {
    _it?.cancel();
    state = TimerState.running;
    elapsed = Duration.zero;
    _t = Timer.periodic(Duration(milliseconds: 10), (t) { elapsed += Duration(milliseconds: 10); notifyListeners(); });
    notifyListeners();
  }
  void stop() {
    if (state != TimerState.running) return;
    _t?.cancel();
    state = TimerState.stopped;
    history.insert(0, SolveRecord(elapsed, currentScramble));
    currentScramble = generateScramble();
    notifyListeners();
  }
  void reset() { _t?.cancel(); _it?.cancel(); state = TimerState.idle; elapsed = Duration.zero; insLeft = Duration(seconds: 15); notifyListeners(); }
  Duration? get ao5 {
    var v = history.take(5).where((h) => h.time.inMilliseconds > 0).toList();
    if (v.length < 3) return null;
    var s = List<Duration>.from(v)..sort();
    s = s.sublist(1, s.length - 1);
    return Duration(milliseconds: s.map((d) => d.inMilliseconds).reduce((a, b) => a + b) ~/ s.length);
  }
  Duration? get ao12 {
    var v = history.take(12).where((h) => h.time.inMilliseconds > 0).toList();
    if (v.length < 8) return null;
    var s = List<Duration>.from(v)..sort();
    s = s.sublist(1, s.length - 1);
    return Duration(milliseconds: s.map((d) => d.inMilliseconds).reduce((a, b) => a + b) ~/ s.length);
  }
  String format(Duration d) {
    if (d.inDays > 0) return 'DNF';
    final m = d.inMinutes, s2 = d.inSeconds % 60, ms = (d.inMilliseconds % 1000) ~/ 10;
    if (m > 0) return '$m:${s2.toString().padLeft(2,'0')}.$ms';
    return '$s2.$ms';
  }
}
