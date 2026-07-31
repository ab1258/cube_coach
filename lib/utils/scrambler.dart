import 'dart:math';
final _r = Random();
const _f = ['U','D','F','B','L','R'];
const _o = {'U':'D','D':'U','F':'B','B':'F','L':'R','R':'L'};
String generateScramble() {
  final len = 20 + _r.nextInt(6);
  final m = <String>[];
  String? lf, lo;
  while (m.length < len) {
    String f;
    do { f = _f[_r.nextInt(6)]; } while (f == lf || f == lo);
    final x = _r.nextDouble();
    m.add(x < 0.5 ? f : x < 0.75 ? "$f'" : "${f}2");
    lo = _o[f]; lf = f;
  }
  return m.join(' ');
}
