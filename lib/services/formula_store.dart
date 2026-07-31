import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/algorithms_data.dart';
class FormulaItemExt { String id, name, algorithm; String? description; bool isCustom; FormulaItemExt({required this.id, required this.name, required this.algorithm, this.description, this.isCustom = false}); Map<String,dynamic> toJson() => {'id':id,'name':name,'algorithm':algorithm,'description':description,'isCustom':isCustom}; factory FormulaItemExt.fromJson(Map<String,dynamic> j) => FormulaItemExt(id:j['id'],name:j['name'],algorithm:j['algorithm'],description:j['description'],isCustom:j['isCustom']??false); }
class FormulaCat { String name; List<FormulaItemExt> items; FormulaCat({required this.name, required this.items}); }
class FormulaStore extends ChangeNotifier {
  static const _k = 'custom_formulas';
  List<FormulaItemExt> _custom = [];
  List<FormulaCat> categories = [];
  FormulaStore() { _init(); }
  Future<void> _init() async { final p = await SharedPreferences.getInstance(); _custom = (p.getStringList(_k) ?? []).map((s) => FormulaItemExt.fromJson(jsonDecode(s))).toList(); _build(); notifyListeners(); }
  Future<void> _save() async { final p = await SharedPreferences.getInstance(); await p.setStringList(_k, _custom.map((i) => jsonEncode(i.toJson())).toList()); }
  void _build() { FormulaItemExt w(FormulaItem i) => FormulaItemExt(id:i.id,name:i.name,algorithm:i.algorithm,description:i.description); categories = [FormulaCat(name:'Cross / X-Cross',items:builtInCross.map(w).toList()), FormulaCat(name:'F2L',items:builtInF2L.map(w).toList()), FormulaCat(name:'OLL',items:builtInOLL.map(w).toList()), FormulaCat(name:'PLL',items:builtInPLL.map(w).toList()), FormulaCat(name:'COLL / ZBLL',items:[...builtInCOLL.map(w),...builtInZBLL.map(w)]), if(_custom.isNotEmpty) FormulaCat(name:'📥 我的导入',items:_custom)]; }
  void addCustom(String n, String a, {String? d}) { _custom.add(FormulaItemExt(id:'c_${DateTime.now().millisecondsSinceEpoch}',name:n,algorithm:a,description:d,isCustom:true)); _save(); _build(); notifyListeners(); }
  void removeCustom(String id) { _custom.removeWhere((i) => i.id == id); _save(); _build(); notifyListeners(); }
  FormulaItemExt? findById(String id) { for (var c in categories) { for (var i in c.items) { if (i.id == id) return i; } } return null; }
}
