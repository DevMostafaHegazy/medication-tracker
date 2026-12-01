import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'promo_poster.dart';

const Key _rootKey = Key('promo-poster-root');
const String _fontFamily = 'PlusJakartaSans';
const String _rawDir = 'promo/raw';
const String _out4x = 'promo/medication-tracker-poster.png';
const String _out2x = 'promo/medication-tracker-poster-1296x900.png';

bool get _enabled => Platform.environment['PROMO'] == '1';

void main() {
  testWidgets(
    'compose promo poster',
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
        '$_rawDir/doctors.png',
      ).readAsBytesSync();
      final Uint8List todayBytes = File(
        '$_rawDir/today.png',
      ).readAsBytesSync();
      final Uint8List taperBytes = File(
        '$_rawDir/taper.png',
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
        doctorsColors = await _imageDistinctColors(doctors);
        todayColors = await _imageDistinctColors(today);
        taperColors = await _imageDistinctColors(taper);
      });
      addTearDown(() {
        icon.dispose();
        doctors.dispose();
        today.dispose();
        taper.dispose();
      });

      _checkSourceImage(
        'doctors',
        doctors,
        doctorsBytes,
        doctorsColors,
        minWidth: 1000,
      );
      _checkSourceImage(
        'today',
        today,
        todayBytes,
        todayColors,
        minWidth: 1000,
      );
      _checkSourceImage(
        'taper',
        taper,
        taperBytes,
        taperColors,
        minWidth: 1000,
      );
      expect(icon.width, 1024);
      expect(icon.height, 1024);
      expect(iconBytes.isNotEmpty, isTrue);

      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: SizedBox(width: 1, height: 1),
        ),
      );
      final BuildContext precacheContext = tester.element(
        find.byType(SizedBox).first,
      );
      await tester.runAsync(() async {
        await Future.wait(<Future<void>>[
          precacheImage(MemoryImage(iconBytes), precacheContext),
          precacheImage(MemoryImage(doctorsBytes), precacheContext),
          precacheImage(MemoryImage(todayBytes), precacheContext),
          precacheImage(MemoryImage(taperBytes), precacheContext),
        ]);
      });

      final PromoArtwork artwork = PromoArtwork(
        icon: icon,
        doctors: doctors,
        today: today,
        taper: taper,
      );

      await _pumpPoster(tester, artwork);
      _checkFonts();
      _checkLayout(tester);

      final _Capture capture4x = await _capture(tester, 4);
      await tester.runAsync(() async {
        await Directory('promo').create(recursive: true);
        await File(_out4x).writeAsBytes(capture4x.png, flush: true);
      });

      tester.view.physicalSize = const Size(1296, 900);
      tester.view.devicePixelRatio = 2;
      tester.view.padding = FakeViewPadding.zero;
      await _pumpPoster(tester, artwork);
      final _Capture capture2x = await _capture(tester, 2);
      await tester.runAsync(() async {
        await File(_out2x).writeAsBytes(capture2x.png, flush: true);
      });

      _checkExportedDimensions(capture4x.png, 2592, 1800, '4x');
      _checkExportedDimensions(capture2x.png, 1296, 900, '2x');
      expect(capture4x.width, 2592);
      expect(capture4x.height, 1800);
      expect(capture2x.width, 1296);
      expect(capture2x.height, 900);
      _checkPixels(capture4x);
      _printReport(doctors, today, taper, icon);

      expect(tester.takeException(), isNull);
    },
    skip: !_enabled,
  );
}

Future<void> _pumpPoster(WidgetTester tester, PromoArtwork artwork) async {
  await tester.pumpWidget(
    RepaintBoundary(
      key: _rootKey,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: PromoPoster(artwork: artwork),
        ),
      ),
    ),
  );
  await tester.pump();
}

Future<_Capture> _capture(WidgetTester tester, double pixelRatio) async {
  late _Capture result;
  await tester.runAsync(() async {
    final RenderRepaintBoundary boundary = tester
        .renderObject<RenderRepaintBoundary>(find.byKey(_rootKey));
    final ui.Image image = await boundary.toImage(pixelRatio: pixelRatio);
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

Future<void> _loadFonts() async {
  final FontLoader loader = FontLoader(_fontFamily);
  for (final String path in <String>[
    'assets/fonts/PlusJakartaSans-Regular.ttf',
    'assets/fonts/PlusJakartaSans-Medium.ttf',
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

Future<int> _imageDistinctColors(ui.Image image) async {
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
  // Ahem renders one em square per character: 18 * 30 = 540 logical px.
  expect(regular, lessThan(400), reason: '400 must use Plus Jakarta Sans');
  expect(medium, lessThan(400), reason: '500 must use Plus Jakarta Sans');
  expect((regular - medium).abs(), greaterThan(0.05));
  debugPrint(
    'PROMO font widths: regular=${regular.toStringAsFixed(2)} '
    'medium=${medium.toStringAsFixed(2)} (Ahem would be 540.00)',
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
    expect(
      text.style?.fontFamily,
      _fontFamily,
      reason: 'Every poster Text must set the bundled family',
    );
  }

  final Rect header = tester.getRect(find.byKey(kPromoHeaderRowKey));
  expect((header.center.dx - kPromoWidth / 2).abs(), lessThanOrEqualTo(1.0));
  expect((header.top - 22).abs(), lessThan(0.01));

  final Rect tagline = tester.getRect(find.byKey(kPromoTaglineKey));
  expect((tagline.top - 78).abs(), lessThan(0.01));
  expect(tagline.center.dx, closeTo(kPromoWidth / 2, 1));

  final Rect footer = tester.getRect(find.byKey(kPromoFooterKey));
  expect((footer.center.dx - kPromoWidth / 2).abs(), lessThanOrEqualTo(1.0));
  expect((footer.top - tagline.bottom - 4).abs(), lessThan(0.01));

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

  expect(centerChip.top - footer.bottom, greaterThanOrEqualTo(12));

  for (final Rect chip in <Rect>[leftChip, centerChip, rightChip]) {
    for (final Rect phone in <Rect>[leftPhone, centerPhone, rightPhone]) {
      expect(chip.overlaps(phone), isFalse);
    }
    expect(chip.overlaps(header), isFalse);
    expect(chip.overlaps(tagline), isFalse);
    expect(chip.overlaps(footer), isFalse);
  }

  expect(leftPhone.left, greaterThanOrEqualTo(40));
  expect(kPromoWidth - rightPhone.right, greaterThanOrEqualTo(40));

  debugPrint(
    'PROMO layout: headerCenter=${header.center.dx.toStringAsFixed(2)} '
    'footerBottom=${footer.bottom.toStringAsFixed(2)} '
    'centerChipTop=${centerChip.top.toStringAsFixed(2)} '
    'gap=${(centerChip.top - footer.bottom).toStringAsFixed(2)}',
  );
  debugPrint(
    'PROMO phones: left=${leftPhone.left.toStringAsFixed(2)}/'
    '${leftPhone.width.toStringAsFixed(2)} '
    'center=${centerPhone.left.toStringAsFixed(2)}/'
    '${centerPhone.width.toStringAsFixed(2)} '
    'right=${rightPhone.left.toStringAsFixed(2)}/'
    '${rightPhone.width.toStringAsFixed(2)} margins='
    '${leftPhone.left.toStringAsFixed(2)}/'
    '${(kPromoWidth - rightPhone.right).toStringAsFixed(2)}',
  );
}

void _checkSourceImage(
  String name,
  ui.Image image,
  Uint8List bytes,
  int distinctColors, {
  required int minWidth,
}) {
  expect(image.width, greaterThanOrEqualTo(minWidth));
  expect(bytes.isNotEmpty, isTrue);
  expect(distinctColors, greaterThan(20), reason: '$name is blank');
  final double aspect = image.height / image.width;
  expect(aspect, inInclusiveRange(1.9, 2.4));
  debugPrint(
    'PROMO source $name: ${image.width}x${image.height} '
    'aspect=${aspect.toStringAsFixed(3)} colors=$distinctColors',
  );
}

void _checkExportedDimensions(
  Uint8List png,
  int width,
  int height,
  String label,
) {
  final ByteData header = ByteData.sublistView(png);
  expect(header.getUint32(0), 0x89504E47);
  expect(header.getUint32(16), width);
  expect(header.getUint32(20), height);
  debugPrint('PROMO exported $label: ${png.length} bytes, ${width}x$height');
}

void _checkPixels(_Capture capture) {
  expect(capture.width, 2592);
  expect(capture.height, 1800);
  expect(capture.rgba.length, capture.width * capture.height * 4);

  final int corner = _pixel(capture, 5, 5);
  expect(
    corner,
    0x0B0B0D,
    reason: 'Poster corner must be the solid background colour',
  );

  // The center phone occupies logical x 228..420, y 168..450.
  final int centerColors = _distinctColorsInRegion(
    capture,
    _logicalRect(228, 168, 192, 282, 4),
  );
  expect(centerColors, greaterThan(10), reason: 'Center phone is blank');
  debugPrint('PROMO center region distinct colours=$centerColors');

  final Map<String, Rect> regions = <String, Rect>{
    'left': _logicalRect(70, 300, 110, 100, 4),
    'center': _logicalRect(245, 210, 155, 170, 4),
    'right': _logicalRect(468, 300, 110, 100, 4),
  };
  for (final MapEntry<String, Rect> entry in regions.entries) {
    final int colors = _distinctColorsInRegion(capture, entry.value);
    expect(colors, greaterThan(10), reason: '${entry.key} region is uniform');
    debugPrint('PROMO ${entry.key} region distinct colours=$colors');
  }
}

int _pixel(_Capture capture, int x, int y) {
  final int offset = (y * capture.width + x) * 4;
  return (capture.rgba[offset] << 16) |
      (capture.rgba[offset + 1] << 8) |
      capture.rgba[offset + 2];
}

int _distinctColorsInRegion(_Capture capture, Rect rect) {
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

Rect _logicalRect(double x, double y, double w, double h, int scale) {
  return Rect.fromLTWH(x * scale, y * scale, w * scale, h * scale);
}

void _printReport(
  ui.Image doctors,
  ui.Image today,
  ui.Image taper,
  ui.Image icon,
) {
  debugPrint('PROMO report');
  debugPrint('  app=$kPromoAppName');
  debugPrint('  doctors=${doctors.width}x${doctors.height}');
  debugPrint('  today=${today.width}x${today.height}');
  debugPrint('  taper=${taper.width}x${taper.height}');
  debugPrint('  icon=${icon.width}x${icon.height}');
  debugPrint('  output4x=$_out4x 2592x1800');
  debugPrint('  output2x=$_out2x 1296x900');
}
