import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
class TwistyPlayerWidget extends StatefulWidget { final String algorithm; final double size; const TwistyPlayerWidget({super.key, required this.algorithm, this.size = 260}); @override State<TwistyPlayerWidget> createState() => _TPWState(); }
class _TPWState extends State<TwistyPlayerWidget> { late WebViewController _c; bool _r = false; @override void initState() { super.initState(); _c = WebViewController()..setJavaScriptMode(JavaScriptMode.unrestricted)..loadFlutterAsset('assets/web/twisty_player.html').then((_) { _r = true; _send(widget.algorithm); }); }
void _send(String a) => _c.runJavaScript('window.setAlg("${a.replaceAll('"','\\"')}")');
@override void didUpdateWidget(covariant TwistyPlayerWidget o) { super.didUpdateWidget(o); if (o.algorithm != widget.algorithm && _r) _send(widget.algorithm); }
@override Widget build(BuildContext c) => SizedBox(width:widget.size,height:widget.size,child:ClipRRect(borderRadius:BorderRadius.circular(16),child:WebViewWidget(controller:_c))); }
