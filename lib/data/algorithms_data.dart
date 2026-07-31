class FormulaItem { const FormulaItem({required this.id, required this.name, required this.algorithm, this.description}); final String id, name, algorithm; final String? description; }
final builtInCross = [FormulaItem(id:'cross_1',name:'White Cross',algorithm:'F R U R\' U\' F\''), FormulaItem(id:'xcross_1',name:'X-Cross FR',algorithm:'R U R\' d R\' U R',description:'Cross同时插pair')];
final builtInF2L = [FormulaItem(id:'f2l_01',name:'F2L 01',algorithm:'R U\' R\' U R U\' R\''), FormulaItem(id:'f2l_02',name:'F2L 02',algorithm:'U R U2 R\' U R U2 R\'')];
final builtInOLL = [FormulaItem(id:'oll_dot',name:'OLL Dot',algorithm:'R U2 R\' U\' R U R\' U\' R U\' R\''), FormulaItem(id:'oll_line',name:'OLL Line',algorithm:'R2 D R\' U2 R D\' R\' U2 R\''), FormulaItem(id:'oll_sune',name:'OLL Sune',algorithm:'R U R\' U R U2 R\'')];
final builtInPLL = [FormulaItem(id:'pll_t',name:'T Perm',algorithm:'R U R U\' R\' F R2 U\' R\' U\' R U R\' F\''), FormulaItem(id:'pll_y',name:'Y Perm',algorithm:'F R U\' R\' U\' R U R\' F\' R U R\' U\' R\' F R F\''), FormulaItem(id:'pll_ua',name:'Ua Perm',algorithm:'R U\' R U R U R U\' R\' U\' R2')];
final builtInCOLL = [FormulaItem(id:'coll_1',name:'COLL 1',algorithm:'R U R\' U\' R\' F R F\'')];
final builtInZBLL = [FormulaItem(id:'zbll_t1',name:'ZBLL T1',algorithm:'R\' U\' R U\' R\' U2 R2 U R\' U R U2 R\'')];
