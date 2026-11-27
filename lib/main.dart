// ☕ کافه هوشمند — نسخه‌ی ۲ (طراحی تیره و لوکس)
// فقط این فایل را در lib/main.dart بگذار. هیچ پکیج و عکس بیرونی لازم نیست؛
// تصویر همه‌ی نوشیدنی‌ها و کیک‌ها با کد کشیده می‌شود (CustomPaint) و انیمیشن دارد.
// کد تخفیف: HOSHMAND (۱۵٪)  |  GOLD10 (۱۰٪)   |   رمز مدیر: 1234
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const App());

// ───────────────────────── رنگ‌ها و ابزارها ─────────────────────────
const kBg = Color(0xFF0A1412), kCard = Color(0xFF12211E), kGold = Color(0xFFFF9F5A);
const kCream = Color(0xFFEFF7F3), kMute = Color(0xFF8DA59E);

String toEn(String s) {
  const e = '0123456789', p = '۰۱۲۳۴۵۶۷۸۹';
  for (var i = 0; i < 10; i++) {
    s = s.replaceAll(p[i], e[i]);
  }
  return s;
}

String fa(Object n) {
  const e = '0123456789', p = '۰۱۲۳۴۵۶۷۸۹';
  var s = n.toString();
  for (var i = 0; i < 10; i++) {
    s = s.replaceAll(e[i], p[i]);
  }
  return s;
}

String money(num n) {
  final s = n.round().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('٬');
    b.write(s[i]);
  }
  return fa(b);
}

String two(int n) => n.toString().padLeft(2, '0');

void toast(BuildContext c, String m) {
  ScaffoldMessenger.of(c)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(m, style: const TextStyle(color: kBg, fontWeight: FontWeight.bold)),
      backgroundColor: kGold,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ));
}

// ───────────────────────── مدل‌ها ─────────────────────────
enum Kind { cup, glass, cake, tea }

class Product {
  final String id, en, desc, cat;
  String name;
  int price, stock;
  bool active = true;
  final int cal;
  final double rate;
  final Kind kind;
  final Color c1, c2;
  Product(this.id, this.name, this.en, this.cat, this.price, this.kind, this.c1, this.c2, this.rate, this.cal, this.desc, {this.stock = 20});
}

final menu = <Product>[
  Product('esp', 'اسپرسو', 'Espresso', 'hot', 65000, Kind.cup, Color(0xFF3B2314), Color(0xFF6F4E37), 4.8, 5,
      'شات غلیظ و خالص قهوه‌ی عربیکا با کرمای طلایی؛ برای کسانی که قهوه را جدی می‌گیرند.'),
  Product('lat', 'لاته', 'Caffè Latte', 'hot', 98000, Kind.cup, Color(0xFFC69C6D), Color(0xFF8B5E3C), 4.7, 150,
      'اسپرسو با شیر بخارداده و فوم ابریشمی؛ ملایم، گرم و دلنشین.'),
  Product('moc', 'موکا', 'Mocha', 'hot', 110000, Kind.cup, Color(0xFF5A3825), Color(0xFFB5835A), 4.6, 290,
      'ترکیب اسپرسو، شکلات تلخ بلژیکی و شیر؛ برای دوست‌داران طعم شکلات.'),
  Product('cap', 'کاپوچینو', 'Cappuccino', 'hot', 95000, Kind.cup, Color(0xFFA9744F), Color(0xFFE3C5A0), 4.7, 120,
      'یک‌سوم اسپرسو، یک‌سوم شیر و یک‌سوم فوم؛ کلاسیک ایتالیایی.'),
  Product('ice', 'آیس لاته', 'Iced Latte', 'cold', 105000, Kind.glass, Color(0xFFD9B38C), Color(0xFF8B5E3C), 4.8, 130,
      'لاته‌ی سرد با یخ فراوان؛ خنک‌ترین دوست روزهای گرم.'),
  Product('lem', 'لیموناد نعنا', 'Mint Lemonade', 'cold', 80000, Kind.glass, Color(0xFFE8E04A), Color(0xFF9BD14B), 4.5, 90,
      'لیموی تازه، نعنای باغی و کمی عسل؛ طراوت خالص.'),
  Product('ber', 'اسموتی توت‌فرنگی', 'Berry Smoothie', 'cold', 115000, Kind.glass, Color(0xFFE0457B), Color(0xFF9B1D54), 4.9, 210,
      'توت‌فرنگی و بلوبری تازه با ماست و کمی وانیل؛ غلیظ و رنگی.'),
  Product('chz', 'چیزکیک توت', 'Berry Cheesecake', 'cake', 125000, Kind.cake, Color(0xFFF3DFC1), Color(0xFFE0457B), 4.9, 380,
      'کرم پنیر ابریشمی روی پایه‌ی بیسکوییتی با سس توت‌فرنگی.'),
  Product('brw', 'براونی شکلاتی', 'Choco Brownie', 'cake', 90000, Kind.cake, Color(0xFF4A2A1A), Color(0xFF7B4B2E), 4.6, 350,
      'براونی نرم و داغ با تکه‌های شکلات تلخ و گردو.'),
  Product('tea', 'چای ماسالا', 'Masala Chai', 'tea', 72000, Kind.tea, Color(0xFFC8782A), Color(0xFF8A4A12), 4.6, 80,
      'چای سیاه با هل، دارچین و زنجبیل؛ عطر و طعم هندی.'),
  Product('tir', 'تیرامیسو', 'Tiramisu', 'cake', 130000, Kind.cake, Color(0xFFE6CFAA), Color(0xFF5A3825), 4.8, 400,
      'لایه‌های ماسکارپونه و بیسکوییت آغشته به قهوه با پودر کاکائو.'),
];

const cats = {'all': 'همه', 'hot': 'قهوه گرم', 'cold': 'نوشیدنی سرد', 'cake': 'شیرینی', 'tea': 'چای'};
const sizeNames = ['کوچک', 'متوسط', 'بزرگ'];
const sizeMult = [0.85, 1.0, 1.25];
const sugarNames = ['بدون شکر', 'کم', 'متوسط', 'زیاد'];

class Line {
  final Product p;
  final int size, sugar;
  int qty;
  Line(this.p, this.size, this.sugar, this.qty);
  int get unit => (p.price * sizeMult[size]).round();
  int get sum => unit * qty;
}

class Order {
  final int no, total, earned;
  final String code;
  final Product first;
  final List<String> names;
  final DateTime at;
  Order(this.no, this.total, this.earned, this.code, this.first, this.names, this.at);
}

// ───────────────────────── منطق برنامه ─────────────────────────
class AppState extends ChangeNotifier {
  final favs = <String>{};
  final cart = <Line>[];
  final orders = <Order>[];
  final sales = <String, int>{};
  final adminPin = '1234';
  bool admin = false;
  final coupons = <String, int>{'HOSHMAND': 15, 'GOLD10': 10};
  final _rnd = math.Random();
  String cat = 'all', query = '';
  String? coupon;
  int points = 0, _no = 100;

  List<Product> get shown => menu.where((p) {
        final q = query.trim().toLowerCase();
        return p.active && (cat == 'all' || p.cat == cat) && (q.isEmpty || p.name.contains(q) || p.en.toLowerCase().contains(q));
      }).toList();

  void setCat(String c) {
    cat = c;
    notifyListeners();
  }

  void setQuery(String q) {
    query = q;
    notifyListeners();
  }

  void toggleFav(String id) {
    favs.contains(id) ? favs.remove(id) : favs.add(id);
    notifyListeners();
  }

  int get count => cart.fold(0, (a, l) => a + l.qty);

  int inCart(Product p) => cart.where((l) => l.p == p).fold(0, (a, l) => a + l.qty);
  int left(Product p) => p.stock - inCart(p);

  String? add(Product p, int size, int sugar, int qty) {
    if (qty > left(p)) return 'فقط ${fa(left(p))} عدد در انبار مانده';
    final ex = cart.where((l) => l.p == p && l.size == size && l.sugar == sugar);
    if (ex.isNotEmpty) {
      ex.first.qty += qty;
    } else {
      cart.add(Line(p, size, sugar, qty));
    }
    notifyListeners();
    return null;
  }

  void removeLine(Line l) {
    cart.remove(l);
    notifyListeners();
  }

  void changeQty(Line l, int d) {
    if (d > 0 && left(l.p) <= 0) return;
    l.qty += d;
    if (l.qty <= 0) cart.remove(l);
    notifyListeners();
  }

  bool applyCoupon(String c) {
    c = c.trim().toUpperCase();
    if (c.isNotEmpty && !coupons.containsKey(c)) return false;
    coupon = c.isEmpty ? null : c;
    notifyListeners();
    return true;
  }

  int get subtotal => cart.fold(0, (a, l) => a + l.sum);
  int get pct => coupons[coupon] ?? 0;
  int get discount => (subtotal * pct / 100).round();
  int get total => subtotal - discount;

  int get revenue => orders.fold(0, (a, o) => a + o.total);

  bool login(String pin) {
    if (toEn(pin.trim()) != adminPin) return false;
    admin = true;
    notifyListeners();
    return true;
  }

  void logout() {
    admin = false;
    notifyListeners();
  }

  void restock(Product p, int q) {
    p.stock += q;
    notifyListeners();
  }

  void setPrice(Product p, int v) {
    p.price = v;
    notifyListeners();
  }

  void toggleActive(Product p) {
    p.active = !p.active;
    notifyListeners();
  }

  void addCoupon(String c, int pct) {
    coupons[c.trim().toUpperCase()] = pct;
    notifyListeners();
  }

  void removeCoupon(String c) {
    coupons.remove(c);
    if (coupon == c) coupon = null;
    notifyListeners();
  }

  void addProduct(String name, String en, String cat, int price, int stock) {
    final k = cat == 'cake' ? Kind.cake : cat == 'cold' ? Kind.glass : cat == 'tea' ? Kind.tea : Kind.cup;
    final c1 = cat == 'cake' ? const Color(0xFFF3DFC1) : cat == 'cold' ? const Color(0xFF4FC3F7) : cat == 'tea' ? const Color(0xFFC8782A) : const Color(0xFF6F4E37);
    final c2 = cat == 'cake' ? const Color(0xFFE0457B) : cat == 'cold' ? const Color(0xFF1E88E5) : cat == 'tea' ? const Color(0xFF8A4A12) : const Color(0xFFC69C6D);
    menu.add(Product('p${menu.length}_${_rnd.nextInt(999)}', name, en.isEmpty ? name : en, cat, price, k, c1, c2, 4.5, 150,
        'آیتم جدید منو که توسط مدیر اضافه شد.', stock: stock));
    notifyListeners();
  }

  String get level => points >= 150 ? 'طلایی' : points >= 50 ? 'نقره‌ای' : 'برنزی';
  int get nextAt => points >= 150 ? 300 : points >= 50 ? 150 : 50;
  double get prog => (points / nextAt).clamp(0.0, 1.0);

  Order checkout() {
    final earned = total ~/ 10000;
    final o = Order(++_no, total, earned, fa(1000 + _rnd.nextInt(9000)), cart.first.p,
        [for (final l in cart) '${l.p.name} × ${fa(l.qty)}'], DateTime.now());
    for (final l in cart) {
      l.p.stock -= l.qty;
      sales[l.p.id] = (sales[l.p.id] ?? 0) + l.qty;
    }
    points += earned;
    orders.insert(0, o);
    cart.clear();
    coupon = null;
    notifyListeners();
    return o;
  }
}

final app = AppState();

// ───────────────────────── نقاشی تصاویر ─────────────────────────
class ArtPainter extends CustomPainter {
  final Kind kind;
  final Color c1, c2;
  final double t;
  ArtPainter(this.kind, this.c1, this.c2, this.t);

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    canvas.drawCircle(Offset(w * .5, h * .55), w * .44, Paint()..color = c2.withAlpha(38));
    canvas.drawOval(Rect.fromCenter(center: Offset(w * .5, h * .9), width: w * .7, height: h * .06),
        Paint()..color = Colors.black.withAlpha(90));
    switch (kind) {
      case Kind.cup:
        _cup(canvas, w, h);
        break;
      case Kind.glass:
        _glass(canvas, w, h);
        break;
      case Kind.cake:
        _cake(canvas, w, h);
        break;
      case Kind.tea:
        _tea(canvas, w, h);
        break;
    }
  }

  void _steam(Canvas canvas, double w, double h, double y0) {
    for (var i = 0; i < 3; i++) {
      final ph = (t + i / 3) % 1.0;
      final x = w * (.38 + .12 * i), y = y0 - ph * h * .16;
      final p = Path()
        ..moveTo(x, y)
        ..cubicTo(x - w * .05, y - h * .05, x + w * .05, y - h * .1, x, y - h * .16);
      canvas.drawPath(
          p,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * .018
            ..strokeCap = StrokeCap.round
            ..color = Colors.white.withAlpha(((1 - ph) * 140).round()));
    }
  }

  void _cup(Canvas canvas, double w, double h) {
    canvas.drawOval(Rect.fromCenter(center: Offset(w * .5, h * .84), width: w * .84, height: h * .1),
        Paint()..color = const Color(0xFFEFE6DA));
    canvas.drawOval(Rect.fromCenter(center: Offset(w * .5, h * .83), width: w * .58, height: h * .055),
        Paint()..color = const Color(0xFFD8CBBA));
    canvas.drawArc(
        Rect.fromLTWH(w * .66, h * .46, w * .24, h * .26),
        -math.pi / 2,
        math.pi,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .045
          ..color = const Color(0xFFF5EEE4));
    final body = Path()
      ..moveTo(w * .2, h * .42)
      ..lineTo(w * .8, h * .42)
      ..quadraticBezierTo(w * .78, h * .8, w * .5, h * .8)
      ..quadraticBezierTo(w * .22, h * .8, w * .2, h * .42)
      ..close();
    canvas.drawPath(
        body,
        Paint()
          ..shader = const LinearGradient(
                  colors: [Colors.white, Color(0xFFE2D6C6)], begin: Alignment.topLeft, end: Alignment.bottomRight)
              .createShader(Rect.fromLTWH(0, 0, w, h)));
    final rim = Rect.fromLTWH(w * .2, h * .37, w * .6, h * .1);
    canvas.drawOval(rim, Paint()..color = Colors.white);
    canvas.drawOval(rim.deflate(w * .018), Paint()..color = c1);
    canvas.drawOval(Rect.fromCenter(center: rim.center, width: w * .26, height: h * .045),
        Paint()..color = c2.withAlpha(150));
    _steam(canvas, w, h, h * .34);
  }

  void _glass(Canvas canvas, double w, double h) {
    final gl = Path()
      ..moveTo(w * .28, h * .22)
      ..lineTo(w * .72, h * .22)
      ..lineTo(w * .66, h * .84)
      ..lineTo(w * .34, h * .84)
      ..close();
    canvas.drawPath(gl, Paint()..color = Colors.white.withAlpha(28));
    canvas.save();
    canvas.clipPath(gl);
    final r = Rect.fromLTWH(0, h * .32, w, h * .6);
    canvas.drawRect(
        r,
        Paint()
          ..shader = LinearGradient(colors: [c1, c2], begin: Alignment.topCenter, end: Alignment.bottomCenter)
              .createShader(r));
    for (var i = 0; i < 3; i++) {
      canvas.save();
      canvas.translate(w * (.4 + .1 * i), h * (.44 + .1 * (i % 2)) + 3 * math.sin(t * 6.28 + i));
      canvas.rotate(.3 * (i + 1));
      canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: w * .14, height: w * .14), Radius.circular(w * .02)),
          Paint()..color = Colors.white.withAlpha(90));
      canvas.restore();
    }
    for (var i = 0; i < 5; i++) {
      canvas.drawCircle(Offset(w * (.38 + .06 * i), h * (.8 - ((t + i * .2) % 1) * .4)), w * .012,
          Paint()..color = Colors.white.withAlpha(110));
    }
    canvas.restore();
    canvas.drawPath(
        gl,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .014
          ..color = Colors.white.withAlpha(150));
    canvas.drawLine(Offset(w * .56, h * .05), Offset(w * .5, h * .7),
        Paint()
          ..strokeWidth = w * .03
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xFFE8503A));
    canvas.drawCircle(Offset(w * .72, h * .22), w * .07, Paint()..color = c2.withAlpha(230));
    canvas.drawCircle(Offset(w * .72, h * .22), w * .045, Paint()..color = Colors.white.withAlpha(120));
  }

  void _cake(Canvas canvas, double w, double h) {
    canvas.drawOval(Rect.fromCenter(center: Offset(w * .5, h * .8), width: w * .92, height: h * .13),
        Paint()..color = const Color(0xFFF2EBE0));
    final dark = Color.lerp(c1, Colors.black, .3)!;
    final side = Path()
      ..moveTo(w * .75, h * .44)
      ..lineTo(w * .9, h * .35)
      ..lineTo(w * .9, h * .68)
      ..lineTo(w * .75, h * .77)
      ..close();
    canvas.drawPath(side, Paint()..color = dark);
    final top = Path()
      ..moveTo(w * .2, h * .44)
      ..lineTo(w * .35, h * .35)
      ..lineTo(w * .9, h * .35)
      ..lineTo(w * .75, h * .44)
      ..close();
    canvas.drawPath(top, Paint()..color = Color.lerp(c1, Colors.white, .25)!);
    final layers = [c1, Color.lerp(c2, Colors.black, .2)!, c1, c2];
    final ys = [.44, .52, .60, .68, .77];
    for (var i = 0; i < 4; i++) {
      canvas.drawRect(Rect.fromLTRB(w * .2, h * ys[i], w * .75, h * ys[i + 1]), Paint()..color = layers[i]);
    }
    canvas.drawPath(
        Path()
          ..moveTo(w * .3, h * .38)
          ..quadraticBezierTo(w * .5, h * .33, w * .7, h * .39),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .02
          ..strokeCap = StrokeCap.round
          ..color = c2);
    canvas.drawCircle(Offset(w * .55, h * .33), w * .06, Paint()..color = const Color(0xFFD81B60));
    canvas.drawCircle(Offset(w * .53, h * .31), w * .016, Paint()..color = Colors.white.withAlpha(170));
    canvas.drawOval(Rect.fromCenter(center: Offset(w * .62, h * .28), width: w * .07, height: h * .03),
        Paint()..color = const Color(0xFF4CAF50));
  }

  void _tea(Canvas canvas, double w, double h) {
    canvas.drawOval(Rect.fromCenter(center: Offset(w * .5, h * .84), width: w * .72, height: h * .08),
        Paint()..color = const Color(0xFFEFE6DA));
    final g = Path()
      ..moveTo(w * .32, h * .28)
      ..cubicTo(w * .3, h * .5, w * .4, h * .55, w * .4, h * .8)
      ..lineTo(w * .6, h * .8)
      ..cubicTo(w * .6, h * .55, w * .7, h * .5, w * .68, h * .28)
      ..close();
    canvas.drawPath(g, Paint()..color = Colors.white.withAlpha(30));
    canvas.save();
    canvas.clipPath(g);
    final r = Rect.fromLTWH(0, h * .36, w, h * .5);
    canvas.drawRect(
        r,
        Paint()
          ..shader = LinearGradient(colors: [c1, c2], begin: Alignment.topCenter, end: Alignment.bottomCenter)
              .createShader(r));
    canvas.restore();
    canvas.drawPath(
        g,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .016
          ..color = Colors.white.withAlpha(170));
    canvas.save();
    canvas.translate(w * .55, h * .55);
    canvas.rotate(-.5);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: w * .05, height: h * .4), Radius.circular(w * .02)),
        Paint()..color = const Color(0xFF6B3A1E));
    canvas.restore();
    canvas.drawArc(Rect.fromCenter(center: Offset(w * .7, h * .28), width: w * .16, height: w * .16), 0, math.pi, true,
        Paint()..color = const Color(0xFFFFD54F));
    _steam(canvas, w, h, h * .25);
  }

  @override
  bool shouldRepaint(ArtPainter o) => o.t != t || o.kind != kind || o.c1 != c1 || o.c2 != c2;
}

class Art extends StatefulWidget {
  final Product p;
  final double size;
  final bool live;
  const Art(this.p, {super.key, this.size = 120, this.live = false});
  @override
  State<Art> createState() => _ArtState();
}

class _ArtState extends State<Art> with SingleTickerProviderStateMixin {
  late final AnimationController c = AnimationController(vsync: this, duration: const Duration(seconds: 3));
  @override
  void initState() {
    super.initState();
    if (widget.live) c.repeat();
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) => CustomPaint(
        size: Size.square(widget.size),
        painter: ArtPainter(widget.p.kind, widget.p.c1, widget.p.c2, widget.live ? c.value : .25),
      ),
    );
  }
}

// ───────────────────────── برنامه و شروع ─────────────────────────
class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'کافه هوشمند',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: kGold, brightness: Brightness.dark),
        scaffoldBackgroundColor: kBg,
      ),
      builder: (c, child) => Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const Splash(),
    );
  }
}

class Splash extends StatefulWidget {
  const Splash({super.key});
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, __, ___) => const Shell(),
        transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            gradient: RadialGradient(colors: [Color(0xFF123B33), kBg], radius: 1.1, center: Alignment(0, -.3))),
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 1400),
            builder: (_, v, child) => Opacity(opacity: v, child: Transform.scale(scale: .8 + .2 * v, child: child)),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Art(menu[1], size: 220, live: true),
              const SizedBox(height: 10),
              const Text('کافه هوشمند', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: kGold)),
              const SizedBox(height: 4),
              const Text('SMART CAFÉ', style: TextStyle(letterSpacing: 6, color: kMute, fontSize: 12)),
              const SizedBox(height: 28),
              const SizedBox(width: 120, child: LinearProgressIndicator(color: kGold, backgroundColor: Colors.white10, minHeight: 3)),
            ]),
          ),
        ),
      ),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int tab = 0;

  Widget nav(int i, IconData ic, String label, {int badge = 0}) {
    final on = tab == i;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => tab = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(horizontal: on ? 18 : 12, vertical: 10),
        decoration: BoxDecoration(color: on ? kGold : Colors.transparent, borderRadius: BorderRadius.circular(22)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Badge(
            isLabelVisible: badge > 0,
            label: Text(fa(badge)),
            child: Icon(ic, color: on ? kBg : kMute),
          ),
          if (on) ...[
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(color: kBg, fontWeight: FontWeight.bold)),
          ],
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: app,
      builder: (context, _) => Scaffold(
        extendBody: true,
        body: IndexedStack(index: tab, children: const [HomePage(), CartPage(), ProfilePage(), AdminPage()]),
        bottomNavigationBar: SafeArea(
          child: Container(
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF16282A),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white10),
              boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 20, offset: Offset(0, 8))],
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              nav(0, Icons.local_cafe_rounded, 'منو'),
              nav(1, Icons.shopping_bag_rounded, 'سبد', badge: app.count),
              nav(2, Icons.workspace_premium_rounded, 'پروفایل'),
              nav(3, Icons.admin_panel_settings_rounded, 'مدیریت'),
            ]),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── صفحه‌ی خانه ─────────────────────────
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String get greet {
    final h = DateTime.now().hour;
    return h < 12 ? 'صبح بخیر ☀️' : h < 17 ? 'ظهر بخیر 🌤' : h < 20 ? 'عصر بخیر 🌇' : 'شب بخیر 🌙';
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: app,
      builder: (context, _) {
        final list = app.shown;
        return SafeArea(
          bottom: false,
          child: CustomScrollView(slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(greet, style: const TextStyle(color: kMute)),
                      const SizedBox(height: 2),
                      const Text('امروز چی میل داری؟', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: kCream)),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white10)),
                    child: Row(children: [
                      const Icon(Icons.stars_rounded, color: kGold, size: 18),
                      const SizedBox(width: 4),
                      Text(fa(app.points), style: const TextStyle(fontWeight: FontWeight.bold, color: kGold)),
                    ]),
                  ),
                ]),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  onChanged: app.setQuery,
                  decoration: InputDecoration(
                    hintText: 'جستجو در منو...  (مثلاً لاته یا cake)',
                    hintStyle: const TextStyle(color: kMute, fontSize: 13),
                    prefixIcon: const Icon(Icons.search_rounded, color: kMute),
                    filled: true,
                    fillColor: kCard,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
            const SliverToBoxAdapter(child: HeroCarousel()),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 56,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  children: [
                    for (final e in cats.entries)
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: GestureDetector(
                          onTap: () => app.setCat(e.key),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: app.cat == e.key ? kGold : kCard,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: app.cat == e.key ? kGold : Colors.white10),
                            ),
                            child: Text(e.value,
                                style: TextStyle(fontWeight: FontWeight.bold, color: app.cat == e.key ? kBg : kCream)),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
                child: Text('منوی امروز  •  ${fa(list.length)} مورد',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kCream)),
              ),
            ),
            if (list.isEmpty)
              const SliverToBoxAdapter(
                  child: Padding(padding: EdgeInsets.all(40), child: Center(child: Text('چیزی پیدا نشد 😕', style: TextStyle(color: kMute)))))
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 230, childAspectRatio: .72, crossAxisSpacing: 14, mainAxisSpacing: 14),
                  delegate: SliverChildBuilderDelegate((c, i) => ProductCard(list[i]), childCount: list.length),
                ),
              ),
          ]),
        );
      },
    );
  }
}

class HeroCarousel extends StatefulWidget {
  const HeroCarousel({super.key});
  @override
  State<HeroCarousel> createState() => _HeroState();
}

class _HeroState extends State<HeroCarousel> {
  final pc = PageController(viewportFraction: .9);
  Timer? timer;
  int cur = 0;
  static const slides = [
    ('آیس لاته تابستونی', '۲۰٪ تخفیف ساعت شاد 🔥', 4, Color(0xFF1F8A70), Color(0xFF0B2A24)),
    ('براونی داغ', 'همراه با سس شکلات 🍫', 8, Color(0xFFB4532A), Color(0xFF2A130B)),
    ('چای ماسالا', 'عطر هل و دارچین ✨', 9, Color(0xFF5B3FA0), Color(0xFF160F2B)),
  ];

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (pc.hasClients) pc.animateToPage((cur + 1) % slides.length, duration: const Duration(milliseconds: 700), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(
        height: 190,
        child: PageView.builder(
          controller: pc,
          itemCount: slides.length,
          onPageChanged: (i) => setState(() => cur = i),
          itemBuilder: (c, i) {
            final s = slides[i];
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 6),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(colors: [s.$4, s.$5], begin: Alignment.topRight, end: Alignment.bottomLeft),
              ),
              child: Stack(children: [
                Positioned(left: -14, bottom: -14, child: Art(menu[s.$3], size: 190, live: true)),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: SizedBox(
                      width: 170,
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                          child: const Text('پیشنهاد ویژه', style: TextStyle(fontSize: 11, color: Colors.white)),
                        ),
                        const SizedBox(height: 8),
                        Text(s.$1, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: Colors.white)),
                        const SizedBox(height: 4),
                        Text(s.$2, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                        const SizedBox(height: 12),
                        FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: kGold, foregroundColor: kBg, visualDensity: VisualDensity.compact),
                          onPressed: () => openDetail(context, menu[s.$3]),
                          child: const Text('سفارش بده', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ]),
                    ),
                  ),
                ),
              ]),
            );
          },
        ),
      ),
      const SizedBox(height: 10),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        for (var i = 0; i < slides.length; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: cur == i ? 22 : 7,
            height: 7,
            decoration: BoxDecoration(color: cur == i ? kGold : Colors.white24, borderRadius: BorderRadius.circular(4)),
          ),
      ]),
    ]);
  }
}

class ProductCard extends StatelessWidget {
  final Product p;
  const ProductCard(this.p, {super.key});
  @override
  Widget build(BuildContext context) {
    final fav = app.favs.contains(p.id);
    return GestureDetector(
      onTap: () => openDetail(context, p),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: Colors.white10),
          gradient: LinearGradient(
              colors: [kCard, Color.alphaBlend(p.c2.withAlpha(55), kCard)], begin: Alignment.topRight, end: Alignment.bottomLeft),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Stack(children: [
              Positioned.fill(child: FittedBox(child: Art(p, size: 130))),
              Positioned(
                top: 0,
                left: 0,
                child: GestureDetector(
                  onTap: () => app.toggleFav(p.id),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Colors.black38, shape: BoxShape.circle),
                    child: Icon(fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        size: 18, color: fav ? const Color(0xFFFF5C7A) : Colors.white70),
                  ),
                ),
              ),
              Positioned(
                top: 2,
                right: 2,
                child: Row(children: [
                  const Icon(Icons.star_rounded, color: kGold, size: 15),
                  Text(fa(p.rate), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ]),
              ),
            ]),
          ),
          Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: kCream)),
          Text(app.left(p) <= 0 ? 'ناموجود ⛔' : app.left(p) < 4 ? 'فقط ${fa(app.left(p))} عدد مانده 🔥' : p.en,
              style: TextStyle(fontSize: 11, color: app.left(p) < 4 ? Colors.orangeAccent : kMute)),
          const SizedBox(height: 6),
          Row(children: [
            Expanded(child: Text('${money(p.price)} ت', style: const TextStyle(color: kGold, fontWeight: FontWeight.bold, fontSize: 13))),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: kGold, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.add_rounded, color: kBg, size: 20),
            ),
          ]),
        ]),
      ),
    );
  }
}

// ───────────────────────── جزئیات محصول ─────────────────────────
void openDetail(BuildContext context, Product p) {
  if (app.left(p) <= 0) {
    toast(context, '${p.name} ناموجود است ⛔');
    return;
  }
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => Detail(p),
  );
}

class Detail extends StatefulWidget {
  final Product p;
  const Detail(this.p, {super.key});
  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  int size = 1, sugar = 1, qty = 1;

  Widget pill(String t, bool on, VoidCallback f) => GestureDetector(
        onTap: f,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: on ? kGold : Colors.white10,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(t, style: TextStyle(fontWeight: FontWeight.bold, color: on ? kBg : kCream, fontSize: 13)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    final unit = (p.price * sizeMult[size]).round();
    return Container(
      height: MediaQuery.of(context).size.height * .88,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
        gradient: LinearGradient(colors: [Color.alphaBlend(p.c2.withAlpha(70), kCard), kBg], begin: Alignment.topCenter, end: Alignment.bottomCenter),
      ),
      child: Column(children: [
        const SizedBox(height: 10),
        Container(width: 44, height: 5, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(3))),
        Expanded(
          child: ListView(padding: const EdgeInsets.fromLTRB(22, 8, 22, 12), children: [
            Center(child: Art(p, size: 240, live: true)),
            Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: kCream)),
                  Text(p.en, style: const TextStyle(color: kMute)),
                ]),
              ),
              Column(children: [
                Row(children: [
                  const Icon(Icons.star_rounded, color: kGold),
                  Text(fa(p.rate), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ]),
                Text('${fa(p.cal)} کالری', style: const TextStyle(color: kMute, fontSize: 12)),
              ]),
            ]),
            const SizedBox(height: 12),
            Text(p.desc, style: const TextStyle(color: kMute, height: 1.8)),
            const SizedBox(height: 18),
            const Text('اندازه', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(children: [
              for (var i = 0; i < 3; i++) Padding(padding: const EdgeInsets.only(left: 8), child: pill(sizeNames[i], size == i, () => setState(() => size = i))),
            ]),
            if (p.cat != 'cake') ...[
              const SizedBox(height: 16),
              const Text('شکر', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (var i = 0; i < 4; i++) pill(sugarNames[i], sugar == i, () => setState(() => sugar = i)),
              ]),
            ],
          ]),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 6, 22, 14),
            child: Row(children: [
              Container(
                decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(20)),
                child: Row(children: [
                  IconButton(onPressed: () => setState(() => qty = math.max(1, qty - 1)), icon: const Icon(Icons.remove_rounded)),
                  Text(fa(qty), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  IconButton(onPressed: () => setState(() => qty = math.min(20, qty + 1)), icon: const Icon(Icons.add_rounded)),
                ]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: kGold, foregroundColor: kBg, padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                  onPressed: () {
                    final err = app.add(p, size, sugar, qty);
                    if (err != null) {
                      toast(context, err);
                      return;
                    }
                    final nav = Navigator.of(context);
                    final ctx = nav.context;
                    nav.pop();
                    toast(ctx, '${p.name} × ${fa(qty)} به سبد اضافه شد ✅');
                  },
                  child: Text('افزودن به سبد  •  ${money(unit * qty)} ت', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ───────────────────────── صفحه‌ی سبد ─────────────────────────
class CartPage extends StatefulWidget {
  const CartPage({super.key});
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final code = TextEditingController();

  Widget row(String k, String v, {bool big = false, Color? c}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(k, style: TextStyle(color: big ? kCream : kMute, fontSize: big ? 17 : 14, fontWeight: big ? FontWeight.bold : null)),
          Text(v, style: TextStyle(color: c ?? (big ? kGold : kCream), fontSize: big ? 19 : 14, fontWeight: FontWeight.bold)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: app,
      builder: (context, _) {
        if (app.cart.isEmpty) {
          return SafeArea(
            child: Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Opacity(opacity: .7, child: Art(menu[0], size: 170, live: true)),
                const SizedBox(height: 10),
                const Text('سبد سفارش خالی است', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: kCream)),
                const SizedBox(height: 6),
                const Text('از منو یک نوشیدنی خوشمزه انتخاب کن ☕', style: TextStyle(color: kMute)),
              ]),
            ),
          );
        }
        return SafeArea(
          bottom: false,
          child: ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 120), children: [
            const Text('سبد سفارش', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: kCream)),
            const Text('برای حذف، کارت را به کنار بکش', style: TextStyle(color: kMute, fontSize: 12)),
            const SizedBox(height: 12),
            for (final l in List<Line>.of(app.cart))
              Dismissible(
                key: ObjectKey(l),
                onDismissed: (_) => app.removeLine(l),
                background: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(color: Colors.red.shade900, borderRadius: BorderRadius.circular(24)),
                  child: const Icon(Icons.delete_rounded, size: 30),
                ),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.white10)),
                  child: Row(children: [
                    Art(l.p, size: 78),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(l.p.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: kCream)),
                        Text('${sizeNames[l.size]}${l.p.cat == 'cake' ? '' : ' • ${sugarNames[l.sugar]}'}',
                            style: const TextStyle(color: kMute, fontSize: 12)),
                        const SizedBox(height: 4),
                        Text('${money(l.sum)} ت', style: const TextStyle(color: kGold, fontWeight: FontWeight.bold)),
                      ]),
                    ),
                    Container(
                      decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(16)),
                      child: Column(children: [
                        InkWell(onTap: () => app.changeQty(l, 1), child: const Padding(padding: EdgeInsets.all(6), child: Icon(Icons.add_rounded, size: 18))),
                        Text(fa(l.qty), style: const TextStyle(fontWeight: FontWeight.bold)),
                        InkWell(onTap: () => app.changeQty(l, -1), child: const Padding(padding: EdgeInsets.all(6), child: Icon(Icons.remove_rounded, size: 18))),
                      ]),
                    ),
                  ]),
                ),
              ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.white10)),
              child: Row(children: [
                Expanded(
                  child: TextField(
                    controller: code,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                      hintText: 'کد تخفیف (HOSHMAND)',
                      hintStyle: const TextStyle(color: kMute, fontSize: 13),
                      prefixIcon: const Icon(Icons.local_offer_rounded, color: kGold),
                      helperText: app.coupon != null ? 'کد ${app.coupon} (${fa(app.pct)}٪) اعمال شد ✅' : null,
                      border: InputBorder.none,
                    ),
                  ),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: kGold, foregroundColor: kBg),
                  onPressed: () {
                    if (!app.applyCoupon(code.text)) toast(context, 'کد تخفیف معتبر نیست ❌');
                  },
                  child: const Text('اعمال'),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.white10)),
              child: Column(children: [
                row('جمع سفارش', '${money(app.subtotal)} ت'),
                row('تخفیف (${fa(app.pct)}٪)', '− ${money(app.discount)} ت', c: Colors.greenAccent),
                row('امتیاز این خرید', '+ ${fa(app.total ~/ 10000)}'),
                const Divider(height: 24, color: Colors.white12),
                row('مبلغ نهایی', '${money(app.total)} ت', big: true),
              ]),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                  backgroundColor: kGold, foregroundColor: kBg, padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22))),
              icon: const Icon(Icons.check_circle_rounded),
              label: const Text('ثبت و پرداخت سفارش', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              onPressed: () {
                final o = app.checkout();
                code.clear();
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => Tracking(o)));
              },
            ),
          ]),
        );
      },
    );
  }
}

// ───────────────────────── پیگیری سفارش ─────────────────────────
class Tracking extends StatefulWidget {
  final Order o;
  const Tracking(this.o, {super.key});
  @override
  State<Tracking> createState() => _TrackingState();
}

class _TrackingState extends State<Tracking> {
  int step = 0;
  Timer? t;
  static const steps = ['سفارش ثبت شد', 'در حال دم‌آوری ☕', 'آماده‌سازی و تزئین ✨', 'آماده‌ی تحویل 🎉'];

  @override
  void initState() {
    super.initState();
    t = Timer.periodic(const Duration(milliseconds: 2500), (x) {
      if (!mounted) return;
      if (step >= 3) {
        x.cancel();
        return;
      }
      setState(() => step++);
    });
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.o;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Color.alphaBlend(o.first.c2.withAlpha(80), kBg), kBg], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(children: [
              Row(children: [
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded)),
                Text('سفارش #${fa(o.no)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ]),
              Art(o.first, size: 220, live: step < 3),
              const SizedBox(height: 6),
              Text(steps[step], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: kGold)),
              const SizedBox(height: 14),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: (step + 1) / 4),
                duration: const Duration(milliseconds: 600),
                builder: (_, v, __) => ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(value: v, minHeight: 8, color: kGold, backgroundColor: Colors.white12)),
              ),
              const SizedBox(height: 20),
              for (var i = 0; i < 4; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(color: i <= step ? kGold : Colors.white12, shape: BoxShape.circle),
                      child: Icon(i <= step ? Icons.check_rounded : Icons.circle, size: i <= step ? 18 : 6, color: i <= step ? kBg : Colors.white30),
                    ),
                    const SizedBox(width: 12),
                    Text(steps[i], style: TextStyle(color: i <= step ? kCream : kMute, fontWeight: i == step ? FontWeight.bold : null)),
                  ]),
                ),
              const Spacer(),
              AnimatedOpacity(
                opacity: step == 3 ? 1 : 0,
                duration: const Duration(milliseconds: 500),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: kGold, borderRadius: BorderRadius.circular(24)),
                  child: Column(children: [
                    const Text('کد تحویل شما', style: TextStyle(color: kBg)),
                    Text(o.code, style: const TextStyle(color: kBg, fontSize: 36, fontWeight: FontWeight.w900, letterSpacing: 8)),
                    Text('+ ${fa(o.earned)} امتیاز وفاداری ⭐', style: const TextStyle(color: kBg, fontWeight: FontWeight.bold)),
                  ]),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), side: const BorderSide(color: kGold)),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('بازگشت به منو', style: TextStyle(color: kGold, fontWeight: FontWeight.bold)),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── پروفایل ─────────────────────────
class RingPainter extends CustomPainter {
  final double v;
  RingPainter(this.v);
  @override
  void paint(Canvas canvas, Size s) {
    final c = Offset(s.width / 2, s.height / 2), r = s.width / 2 - 8;
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(c, r, p..color = Colors.white12);
    canvas.drawArc(Rect.fromCircle(center: c, radius: r), -math.pi / 2, 2 * math.pi * v, false, p..color = kGold);
  }

  @override
  bool shouldRepaint(RingPainter o) => o.v != v;
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget stat(IconData ic, String v, String l) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white10)),
          child: Column(children: [
            Icon(ic, color: kGold),
            const SizedBox(height: 4),
            Text(v, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
            Text(l, style: const TextStyle(color: kMute, fontSize: 11)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: app,
      builder: (context, _) {
        final favs = menu.where((p) => app.favs.contains(p.id)).toList();
        final spent = app.orders.fold(0, (a, o) => a + o.total);
        return SafeArea(
          bottom: false,
          child: ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 120), children: [
            const Text('باشگاه مشتریان', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: kCream)),
            const SizedBox(height: 16),
            Center(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: app.prog),
                duration: const Duration(milliseconds: 900),
                builder: (_, v, __) => SizedBox(
                  width: 170,
                  height: 170,
                  child: CustomPaint(
                    painter: RingPainter(v),
                    child: Center(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.workspace_premium_rounded, color: kGold, size: 34),
                        Text('سطح ${app.level}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: kCream)),
                        Text('${fa(app.points)} / ${fa(app.nextAt)}', style: const TextStyle(color: kMute)),
                      ]),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Center(child: Text('با هر ۱۰ هزار تومان خرید، ۱ امتیاز می‌گیری', style: const TextStyle(color: kMute, fontSize: 12))),
            const SizedBox(height: 16),
            Row(children: [
              stat(Icons.receipt_long_rounded, fa(app.orders.length), 'سفارش'),
              const SizedBox(width: 10),
              stat(Icons.favorite_rounded, fa(favs.length), 'علاقه‌مندی'),
              const SizedBox(width: 10),
              stat(Icons.payments_rounded, money(spent), 'کل خرید (ت)'),
            ]),
            const SizedBox(height: 20),
            const Text('❤️ علاقه‌مندی‌ها', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (favs.isEmpty)
              const Text('با زدن قلب روی کارت‌ها اینجا ذخیره می‌شوند', style: TextStyle(color: kMute))
            else
              SizedBox(
                height: 120,
                child: ListView(scrollDirection: Axis.horizontal, children: [
                  for (final p in favs)
                    GestureDetector(
                      onTap: () => openDetail(context, p),
                      child: Container(
                        width: 110,
                        margin: const EdgeInsets.only(left: 10),
                        decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white10)),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Art(p, size: 70),
                          Text(p.name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        ]),
                      ),
                    ),
                ]),
              ),
            const SizedBox(height: 20),
            const Text('🧾 تاریخچه‌ی سفارش‌ها', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (app.orders.isEmpty) const Text('هنوز سفارشی ثبت نکرده‌ای', style: TextStyle(color: kMute)),
            for (final o in app.orders)
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white10)),
                child: Row(children: [
                  Art(o.first, size: 54),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('سفارش #${fa(o.no)}  •  ${fa('${two(o.at.hour)}:${two(o.at.minute)}')}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(o.names.join('، '), maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: kMute, fontSize: 12)),
                    ]),
                  ),
                  Text('${money(o.total)} ت', style: const TextStyle(color: kGold, fontWeight: FontWeight.bold)),
                ]),
              ),
          ]),
        );
      },
    );
  }
}

// ───────────────────────── بخش مدیریت ─────────────────────────
Future<String?> askText(BuildContext context, String title, String label, {String initial = '', bool number = true}) {
  final c = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: kCard,
      title: Text(title),
      content: TextField(
        controller: c,
        autofocus: true,
        keyboardType: number ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: kGold, foregroundColor: kBg),
          onPressed: () => Navigator.pop(ctx, number ? toEn(c.text.trim()) : c.text.trim()),
          child: const Text('تأیید'),
        ),
      ],
    ),
  );
}

Future<void> addProductDialog(BuildContext context) async {
  final n = TextEditingController(), e = TextEditingController(), p = TextEditingController(), s = TextEditingController();
  String cat = 'hot';
  String? err;
  await showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) => AlertDialog(
        backgroundColor: kCard,
        title: const Text('محصول جدید'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: n, decoration: const InputDecoration(labelText: 'نام فارسی')),
            TextField(controller: e, decoration: const InputDecoration(labelText: 'نام انگلیسی (اختیاری)')),
            TextField(controller: p, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'قیمت (تومان)')),
            TextField(controller: s, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'موجودی')),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: cat,
              items: [for (final x in cats.entries.where((x) => x.key != 'all')) DropdownMenuItem(value: x.key, child: Text(x.value))],
              onChanged: (v) => set(() => cat = v!),
              decoration: const InputDecoration(labelText: 'دسته'),
            ),
            if (err != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(err!, style: const TextStyle(color: Colors.redAccent))),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: kGold, foregroundColor: kBg),
            onPressed: () {
              final pr = int.tryParse(toEn(p.text.trim())), st = int.tryParse(toEn(s.text.trim()));
              if (n.text.trim().isEmpty || pr == null || pr <= 0 || st == null || st < 0) {
                set(() => err = 'همه فیلدها را درست پر کن');
                return;
              }
              app.addProduct(n.text.trim(), e.text.trim(), cat, pr, st);
              Navigator.pop(ctx);
              toast(context, 'محصول جدید به منو اضافه شد ✅');
            },
            child: const Text('افزودن'),
          ),
        ],
      ),
    ),
  );
}

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});
  @override
  State<AdminPage> createState() => _AdminState();
}

class _AdminState extends State<AdminPage> {
  final pin = TextEditingController();
  int tries = 0;
  String? err;

  Widget box(String title, List<Widget> kids, {Widget? trailing}) => Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.white10)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: kCream))),
            if (trailing != null) trailing,
          ]),
          const SizedBox(height: 10),
          ...kids,
        ]),
      );

  Widget stat(IconData ic, String v, String l) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white10)),
          child: Column(children: [
            Icon(ic, color: kGold),
            const SizedBox(height: 4),
            Text(v, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15), textAlign: TextAlign.center),
            Text(l, style: const TextStyle(color: kMute, fontSize: 11), textAlign: TextAlign.center),
          ]),
        ),
      );

  Widget login() => SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.lock_rounded, size: 64, color: kGold),
              const SizedBox(height: 10),
              const Text('ورود مدیر', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: kCream)),
              const SizedBox(height: 4),
              const Text('برای دیدن گزارش و مدیریت انبار، رمز را وارد کن', style: TextStyle(color: kMute, fontSize: 12)),
              const SizedBox(height: 18),
              TextField(
                controller: pin,
                obscureText: true,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22, letterSpacing: 8),
                decoration: InputDecoration(
                  errorText: err,
                  filled: true,
                  fillColor: kCard,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                ),
                onSubmitted: (_) => submit(),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: kGold, foregroundColor: kBg, padding: const EdgeInsets.symmetric(vertical: 16)),
                  onPressed: submit,
                  child: const Text('ورود', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                ),
              ),
            ]),
          ),
        ),
      );

  void submit() {
    if (app.login(pin.text)) {
      pin.clear();
      setState(() {
        err = null;
        tries = 0;
      });
      toast(context, 'خوش آمدی مدیر ✅');
    } else {
      pin.clear();
      setState(() {
        tries++;
        err = 'رمز اشتباه است (${fa(tries)} بار)';
      });
    }
  }

  Widget dash() {
    final orders = app.orders;
    final avg = orders.isEmpty ? 0 : app.revenue ~/ orders.length;
    final low = menu.where((p) => p.stock < 4).length;
    final top = menu.where((p) => (app.sales[p.id] ?? 0) > 0).toList()
      ..sort((a, b) => (app.sales[b.id] ?? 0).compareTo(app.sales[a.id] ?? 0));
    final maxSale = top.isEmpty ? 1 : app.sales[top.first.id]!;
    return SafeArea(
      bottom: false,
      child: ListView(padding: const EdgeInsets.fromLTRB(16, 14, 16, 120), children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(children: [
            const Expanded(child: Text('پنل مدیریت', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: kCream))),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(side: const BorderSide(color: kGold)),
              onPressed: app.logout,
              icon: const Icon(Icons.logout_rounded, color: kGold, size: 18),
              label: const Text('خروج', style: TextStyle(color: kGold)),
            ),
          ]),
        ),
        const SizedBox(height: 14),
        Row(children: [
          stat(Icons.payments_rounded, money(app.revenue), 'کل درآمد (ت)'),
          stat(Icons.receipt_long_rounded, fa(orders.length), 'تعداد سفارش'),
          stat(Icons.trending_up_rounded, money(avg), 'میانگین سفارش'),
        ]),
        const SizedBox(height: 8),
        Row(children: [
          stat(Icons.warning_amber_rounded, fa(low), 'کم‌موجودی'),
          stat(Icons.coffee_rounded, fa(menu.where((p) => p.active).length), 'محصول فعال'),
          stat(Icons.local_offer_rounded, fa(app.coupons.length), 'کد تخفیف'),
        ]),
        const SizedBox(height: 14),
        box('🏆 پرفروش‌ترین‌ها', [
          if (top.isEmpty) const Text('هنوز فروشی ثبت نشده', style: TextStyle(color: kMute)),
          for (final p in top.take(5))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(children: [
                SizedBox(width: 90, child: Text(p.name, style: const TextStyle(fontSize: 13))),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(value: (app.sales[p.id] ?? 0) / maxSale, minHeight: 9, color: kGold, backgroundColor: Colors.white12),
                  ),
                ),
                const SizedBox(width: 8),
                Text(fa(app.sales[p.id] ?? 0), style: const TextStyle(fontWeight: FontWeight.bold)),
              ]),
            ),
        ]),
        box(
          '📦 انبار و قیمت‌ها',
          [
            for (final p in menu)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(18)),
                child: Row(children: [
                  Opacity(opacity: p.active ? 1 : .4, child: Art(p, size: 52)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text('${money(p.price)} ت  •  موجودی: ${fa(p.stock)}',
                          style: TextStyle(fontSize: 12, color: p.stock < 4 ? Colors.orangeAccent : kMute)),
                    ]),
                  ),
                  IconButton(
                    tooltip: 'شارژ انبار',
                    icon: const Icon(Icons.add_circle_rounded, color: Colors.greenAccent),
                    onPressed: () async {
                      final v = await askText(context, 'شارژ ${p.name}', 'تعداد افزوده‌شده');
                      final q = int.tryParse(v ?? '');
                      if (q != null && q > 0) {
                        app.restock(p, q);
                      } else if (v != null && mounted) {
                        toast(context, 'عدد معتبر وارد کن');
                      }
                    },
                  ),
                  IconButton(
                    tooltip: 'تغییر قیمت',
                    icon: const Icon(Icons.edit_rounded, color: kGold),
                    onPressed: () async {
                      final v = await askText(context, 'قیمت ${p.name}', 'قیمت جدید (تومان)', initial: p.price.toString());
                      final q = int.tryParse(v ?? '');
                      if (q != null && q > 0) {
                        app.setPrice(p, q);
                      } else if (v != null && mounted) {
                        toast(context, 'قیمت معتبر وارد کن');
                      }
                    },
                  ),
                  Switch(value: p.active, activeColor: kGold, onChanged: (_) => app.toggleActive(p)),
                ]),
              ),
          ],
          trailing: FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: kGold, foregroundColor: kBg, visualDensity: VisualDensity.compact),
            onPressed: () => addProductDialog(context),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('محصول'),
          ),
        ),
        box(
          '🏷 کدهای تخفیف',
          [
            for (final e in app.coupons.entries)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.local_offer_rounded, color: kGold),
                title: Text(e.key, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
                subtitle: Text('${fa(e.value)}٪ تخفیف'),
                trailing: IconButton(icon: const Icon(Icons.delete_rounded, color: Colors.redAccent), onPressed: () => app.removeCoupon(e.key)),
              ),
          ],
          trailing: FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: kGold, foregroundColor: kBg, visualDensity: VisualDensity.compact),
            onPressed: () async {
              final c = await askText(context, 'کد تخفیف جدید', 'کد (انگلیسی)', number: false);
              if (c == null || c.isEmpty || !mounted) return;
              final v = await askText(context, 'درصد تخفیف', 'عدد بین ۱ تا ۹۰');
              final pct = int.tryParse(v ?? '');
              if (pct == null || pct < 1 || pct > 90) {
                if (mounted) toast(context, 'درصد معتبر نیست');
                return;
              }
              app.addCoupon(c, pct);
            },
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('کد'),
          ),
        ),
        box('🧾 آخرین سفارش‌ها', [
          if (orders.isEmpty) const Text('سفارشی ثبت نشده', style: TextStyle(color: kMute)),
          for (final o in orders.take(8))
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Art(o.first, size: 40),
              title: Text('سفارش #${fa(o.no)}  •  ${fa('${two(o.at.hour)}:${two(o.at.minute)}')}'),
              subtitle: Text(o.names.join('، '), maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: Text('${money(o.total)} ت', style: const TextStyle(color: kGold, fontWeight: FontWeight.bold)),
            ),
        ]),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(listenable: app, builder: (context, _) => app.admin ? dash() : login());
  }
}