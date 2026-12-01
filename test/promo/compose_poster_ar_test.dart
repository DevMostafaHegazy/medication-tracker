import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'promo_poster.dart';

const Key _rootKey = Key('promo-poster-ar-root');
const String _fontFamily = 'IBMPlexSansArabic';
const String _out = 'promo/medication-tracker-poster-ar.png';

bool get _enabled =>
    Platform.environment['PROMO'] == '1' &&
    Platform.environment['PROMO_AR'] == '1';

void main() {
  testWidgets(
    'compose Arabic promo poster',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(2592, 1800);
      tester.view.devicePixelRatio = 4;
      tester.view.padding = FakeViewPadding.zero;
      addTearDown(tester.view.reset);

      await _loadFonts();

      final Uint8List iconBytes = File(
        'assets/icon/icon_1024.png',
      ).readAsBytesSync();
      final Uint8List doctorsBytes = File(
        'promo/raw/ar/doctors.png',
      ).readAsBytesSync();
      final Uint8List todayBytes = File(
        'promo/raw/ar/today.png',
      ).readAsBytesSync();
      final Uint8List taperBytes = File(
        'promo/raw/ar/taper.png',
      ).readAsBytesSync();

      late ui.Image icon;
      late ui.Image doctors;
      late ui.Image today;
      late ui.Image taper;
      late int doctorsColors;
      late int todayColors;
      late int taperColors;
      await tester.runAsync(() async {
        icon = await _decode(iconBytes);
        doctors = await _decode(doctorsBytes);
        today = await _decode(todayBytes);
        taper = await _decode(taperBytes);
        doctorsColors = await _colors(doctors);
        todayColors = await _colors(today);
        taperColors = await _colors(taper);
      });
      addTearDown(() {
        icon.dispose();
        doctors.dispose();
        today.dispose();
        taper.dispose();
      });

      _checkSource('doctors', doctors, doctorsColors);
      _checkSource('today', today, todayColors);
      _checkSource('taper', taper, taperColors);
      expect(icon.width, 1024);
      expect(icon.height, 1024);

      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: SizedBox(width: 1, height: 1),
        ),
      );
      final BuildContext context = tester.element(find.byType(SizedBox).first);
      await tester.runAsync(() async {
        await Future.wait(<Future<void>>[
          precacheImage(MemoryImage(iconBytes), context),
          precacheImage(MemoryImage(doctorsBytes), context),
          precacheImage(MemoryImage(todayBytes), context),
          precacheImage(MemoryImage(taperBytes), context),
        ]);
      });

      await tester.pumpWidget(
        RepaintBoundary(
          key: _rootKey,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Align(
              alignment: Alignment.topLeft,
              child: PromoPoster(
                artwork: PromoArtwork(
                  icon: icon,
                  doctors: doctors,
                  today: today,
                  taper: taper,
                ),
                appName: kPromoAppNameAr,
                tagline: 'لا تفوّت جرعتك أبداً.',
                footer: 'مجاني · مفتوح المصدر · يعمل بدون إنترنت',
                doctorsChip: 'الأطباء والزيارات',
                todayChip: 'تذكيرات ذكية',
                taperChip: 'خطط تقليل الجرعة',
                fontFamily: _fontFamily,
                rtl: true,
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      _checkFonts();
      _checkLayout(tester);

      final _Capture capture = await _capture(tester);
      await tester.runAsync(() async {
        await Directory('promo').create(recursive: true);
        await File(_out).writeAsBytes(capture.png, flush: true);
      });

      final ByteData header = ByteData.sublistView(capture.png);
      expect(header.getUint32(0), 0x89504E47);
      expect(header.getUint32(16), 2592);
      expect(header.getUint32(20), 1800);
      expect(capture.width, 2592);
      expect(capture.height, 1800);
      _checkPixels(capture);

      debugPrint('PROMO AR report');
      debugPrint('  app=$kPromoAppNameAr');
      debugPrint('  doctors=${doctors.width}x${doctors.height}');
      debugPrint('  today=${today.width}x${today.height}');
      debugPrint('  taper=${taper.width}x${taper.height}');
      debugPrint('  output=$_out 2592x1800');
      expect(tester.takeException(), isNull);
    },
    skip: !_enabled,
  );
}

Future<void> _loadFonts() async {
  final FontLoader loader = FontLoader(_fontFamily);
  for (final String path in <String>[
    'assets/fonts/IBMPlexSansArabic-Regular.ttf',
    'assets/fonts/IBMPlexSansArabic-Medium.ttf',
  ]) {
    final Uint8List bytes = File(path).readAsBytesSync();
    expect(bytes.isNotEmpty, isTrue, reason: '$path must not be empty');
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

Future<ui.Image> _decode(Uint8List bytes) async {
  final ui.Codec codec = await ui.instantiateImageCodec(bytes);
  final ui.FrameInfo frame = await codec.getNextFrame();
  return frame.image;
}

Future<int> _colors(ui.Image image) async {
  final ByteData? data = await image.toByteData(
    format: ui.ImageByteFormat.rawRgba,
  );
  final Uint8List rgba = data!.buffer.asUint8List();
  final Set<int> colors = <int>{};
  final int stepX = (image.width / 64).ceil();
  final int stepY = (image.height / 64).ceil();
  for (int y = 0; y < image.height; y += stepY) {
    for (int x = 0; x < image.width; x += stepX) {
      final int offset = (y * image.width + x) * 4;
      colors.add(
        (rgba[offset] << 24) |
            (rgba[offset + 1] << 16) |
            (rgba[offset + 2] << 8) |
            rgba[offset + 3],
      );
    }
  }
  return colors.length;
}

void _checkFonts() {
  final double regular = _measure('Medication Tracker', 30, FontWeight.w400);
  final double medium = _measure('Medication Tracker', 30, FontWeight.w500);
  expect(regular, lessThan(400), reason: '400 must use IBM Plex Sans Arabic');
  expect(medium, lessThan(400), reason: '500 must use IBM Plex Sans Arabic');
  expect((regular - medium).abs(), greaterThan(0.05));
  debugPrint(
    'PROMO AR font widths: regular=${regular.toStringAsFixed(2)} '
    'medium=${medium.toStringAsFixed(2)}',
  );
}

double _measure(String text, double size, FontWeight weight) {
  final TextPainter painter = TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(
        fontFamily: _fontFamily,
        fontSize: size,
        fontWeight: weight,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  final double width = painter.width;
  painter.dispose();
  return width;
}

void _checkLayout(WidgetTester tester) {
  final List<Text> texts = tester
      .widgetList<Text>(find.byType(Text))
      .toList(growable: false);
  expect(texts.length, 6);
  for (final Text text in texts) {
    expect(text.style?.fontFamily, _fontFamily);
  }

  final Rect header = tester.getRect(find.byKey(kPromoHeaderRowKey));
  final Rect tagline = tester.getRect(find.byKey(kPromoTaglineKey));
  final Rect footer = tester.getRect(find.byKey(kPromoFooterKey));
  final Rect leftPhone = tester.getRect(
    find.byKey(const Key('promo-phone-left')),
  );
  final Rect centerPhone = tester.getRect(
    find.byKey(const Key('promo-phone-center')),
  );
  final Rect rightPhone = tester.getRect(
    find.byKey(const Key('promo-phone-right')),
  );
  final Rect leftChip = tester.getRect(
    find.byKey(const Key('promo-chip-left')),
  );
  final Rect centerChip = tester.getRect(find.byKey(kPromoCenterChipKey));
  final Rect rightChip = tester.getRect(
    find.byKey(const Key('promo-chip-right')),
  );

  expect((header.center.dx - kPromoWidth / 2).abs(), lessThanOrEqualTo(1));
  expect((header.top - 22).abs(), lessThan(0.01));
  expect((tagline.top - 78).abs(), lessThan(0.01));
  expect((footer.center.dx - kPromoWidth / 2).abs(), lessThanOrEqualTo(1));
  expect((footer.top - tagline.bottom - 4).abs(), lessThan(0.01));
  expect(centerChip.top - footer.bottom, greaterThanOrEqualTo(12));

  void expectPhone(Rect rect, double left, double width) {
    expect(rect.left, closeTo(left, 0.5));
    expect(rect.width, closeTo(width, 0.5));
  }

  expectPhone(leftPhone, 52.4, 153.6);
  expectPhone(centerPhone, 228, 192);
  expectPhone(rightPhone, 442, 153.6);
  expect(leftPhone.top, closeTo(270.4, 0.5));
  expect(centerPhone.top, closeTo(168, 0.5));
  expect(rightPhone.top, closeTo(270.4, 0.5));
  expect(leftChip.bottom, closeTo(leftPhone.top - 10, 0.5));
  expect(centerChip.bottom, closeTo(centerPhone.top - 10, 0.5));
  expect(rightChip.bottom, closeTo(rightPhone.top - 10, 0.5));

  expect(
    (leftPhone.center.dx - leftChip.center.dx).abs(),
    lessThanOrEqualTo(1),
  );
  expect(
    (centerPhone.center.dx - centerChip.center.dx).abs(),
    lessThanOrEqualTo(1),
  );
  expect(
    (rightPhone.center.dx - rightChip.center.dx).abs(),
    lessThanOrEqualTo(1),
  );
  expect(leftPhone.left, greaterThanOrEqualTo(40));
  expect(kPromoWidth - rightPhone.right, greaterThanOrEqualTo(40));

  for (final Rect chip in <Rect>[leftChip, centerChip, rightChip]) {
    for (final Rect phone in <Rect>[leftPhone, centerPhone, rightPhone]) {
      expect(chip.overlaps(phone), isFalse);
    }
    expect(chip.overlaps(header), isFalse);
    expect(chip.overlaps(tagline), isFalse);
    expect(chip.overlaps(footer), isFalse);
  }

  debugPrint(
    'PROMO AR layout: headerCenter=${header.center.dx.toStringAsFixed(2)} '
    'gap=${(centerChip.top - footer.bottom).toStringAsFixed(2)} '
    'margins=${leftPhone.left.toStringAsFixed(2)}/'
    '${(kPromoWidth - rightPhone.right).toStringAsFixed(2)}',
  );
}

void _checkSource(String name, ui.Image image, int colors) {
  expect(image.width, greaterThanOrEqualTo(1000));
  expect(colors, greaterThan(20), reason: '$name is blank');
  final double aspect = image.height / image.width;
  expect(aspect, inInclusiveRange(1.9, 2.4));
  debugPrint(
    'PROMO AR source $name: ${image.width}x${image.height} '
    'aspect=${aspect.toStringAsFixed(3)} colors=$colors',
  );
}

Future<_Capture> _capture(WidgetTester tester) async {
  late _Capture result;
  await tester.runAsync(() async {
    final RenderRepaintBoundary boundary = tester
        .renderObject<RenderRepaintBoundary>(find.byKey(_rootKey));
    final ui.Image image = await boundary.toImage(pixelRatio: 4);
    final ByteData? png = await image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    final ByteData? raw = await image.toByteData(
      format: ui.ImageByteFormat.rawRgba,
    );
    result = _Capture(
      png: png!.buffer.asUint8List(),
      rgba: raw!.buffer.asUint8List(),
      width: image.width,
      height: image.height,
    );
    image.dispose();
  });
  return result;
}

class _Capture {
  const _Capture({
    required this.png,
    required this.rgba,
    required this.width,
    required this.height,
  });

  final Uint8List png;
  final Uint8List rgba;
  final int width;
  final int height;
}

void _checkPixels(_Capture capture) {
  expect(capture.rgba.length, capture.width * capture.height * 4);
  expect(_pixel(capture, 5, 5), 0x0B0B0D);
  final int centerColors = _regionColors(
    capture,
    Rect.fromLTWH(228 * 4, 168 * 4, 192 * 4, 282 * 4),
  );
  expect(centerColors, greaterThan(10), reason: 'Center phone is blank');
  final int leftColors = _regionColors(
    capture,
    Rect.fromLTWH(70 * 4, 300 * 4, 110 * 4, 100 * 4),
  );
  final int rightColors = _regionColors(
    capture,
    Rect.fromLTWH(468 * 4, 300 * 4, 110 * 4, 100 * 4),
  );
  expect(leftColors, greaterThan(10));
  expect(rightColors, greaterThan(10));
  debugPrint(
    'PROMO AR pixels: corner=#0B0B0D center=$centerColors '
    'left=$leftColors right=$rightColors',
  );
}

int _pixel(_Capture capture, int x, int y) {
  final int offset = (y * capture.width + x) * 4;
  return (capture.rgba[offset] << 16) |
      (capture.rgba[offset + 1] << 8) |
      capture.rgba[offset + 2];
}

int _regionColors(_Capture capture, Rect rect) {
  final Set<int> colors = <int>{};
  final int left = rect.left.floor().clamp(0, capture.width - 1);
  final int top = rect.top.floor().clamp(0, capture.height - 1);
  final int right = rect.right.ceil().clamp(0, capture.width);
  final int bottom = rect.bottom.ceil().clamp(0, capture.height);
  const int step = 3;
  for (int y = top; y < bottom; y += step) {
    for (int x = left; x < right; x += step) {
      colors.add(_pixel(capture, x, y));
      if (colors.length > 4096) return colors.length;
    }
  }
  return colors.length;
}
