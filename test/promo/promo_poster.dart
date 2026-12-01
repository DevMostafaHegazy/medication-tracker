import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// The single place the poster's product name is defined.
const String kPromoAppName = 'Medication Tracker';

/// Arabic title; intentionally the same product name unless changed here.
const String kPromoAppNameAr = kPromoAppName;

const double kPromoWidth = 648;
const double kPromoHeight = 450;
const Color kPromoBackground = Color(0xFF0B0B0D);
const Color kPromoPhoneFrame = Color(0xFF3A3A40);
const Color kPromoWhite = Color(0xFFFFFFFF);

const Key kPromoHeaderRowKey = Key('promo-header-row');
const Key kPromoTaglineKey = Key('promo-tagline');
const Key kPromoFooterKey = Key('promo-footer');
const Key kPromoCenterChipKey = Key('promo-chip-center');

/// Geometry of one phone column on the poster.
@immutable
class PromoPhoneSpec {
  const PromoPhoneSpec({
    required this.id,
    required this.label,
    required this.left,
    required this.top,
    required this.width,
    required this.rotationDegrees,
    required this.pivotY,
    required this.image,
  });

  final String id;
  final String label;
  final double left;
  final double top;
  final double width;
  final double rotationDegrees;
  final double pivotY;
  final ui.Image image;

  Key get phoneKey => Key('promo-phone-$id');
  Key get chipKey => Key('promo-chip-$id');
}

/// A fully-loaded set of poster art.
class PromoArtwork {
  const PromoArtwork({
    required this.icon,
    required this.doctors,
    required this.today,
    required this.taper,
  });

  final ui.Image icon;
  final ui.Image doctors;
  final ui.Image today;
  final ui.Image taper;
}

/// The fixed 648 x 450 promotional composition.
class PromoPoster extends StatelessWidget {
  const PromoPoster({
    super.key,
    required this.artwork,
    this.appName = kPromoAppName,
    this.tagline = 'Never miss a dose.',
    this.footer = 'Free · Open source · Works offline',
    this.doctorsChip = 'Doctors & visits',
    this.todayChip = 'Smart reminders',
    this.taperChip = 'Taper plans',
    this.fontFamily = 'PlusJakartaSans',
    this.rtl = false,
  });

  final PromoArtwork artwork;
  final String appName;
  final String tagline;
  final String footer;
  final String doctorsChip;
  final String todayChip;
  final String taperChip;
  final String fontFamily;
  final bool rtl;

  double _imageHeight(ui.Image image, double width) {
    return width * image.height / image.width;
  }

  @override
  Widget build(BuildContext context) {
    final PromoPhoneSpec left = PromoPhoneSpec(
      id: 'left',
      label: doctorsChip,
      left: 52.4,
      top: 270.4,
      width: 153.6,
      rotationDegrees: -3,
      pivotY: 156.8,
      image: artwork.doctors,
    );
    final PromoPhoneSpec center = PromoPhoneSpec(
      id: 'center',
      label: todayChip,
      left: 228,
      top: 168,
      width: 192,
      rotationDegrees: 0,
      pivotY: 196,
      image: artwork.today,
    );
    final PromoPhoneSpec right = PromoPhoneSpec(
      id: 'right',
      label: taperChip,
      left: 442,
      top: 270.4,
      width: 153.6,
      rotationDegrees: 3,
      pivotY: 156.8,
      image: artwork.taper,
    );

    return SizedBox(
      width: kPromoWidth,
      height: kPromoHeight,
      child: ClipRect(
        clipBehavior: Clip.hardEdge,
        child: ColoredBox(
          color: kPromoBackground,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              _phone(left),
              _phone(right),
              _phone(center),
              _chip(left),
              _chip(center),
              _chip(right),
              _header(),
              _tagline(),
              _footerLine(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Positioned(
      left: 0,
      right: 0,
      top: 22,
      child: Center(
        child: Row(
          key: kPromoHeaderRowKey,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 46,
                height: 46,
                child: RawImage(image: artwork.icon, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              appName,
              maxLines: 1,
              softWrap: false,
              textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
              style: TextStyle(
                fontFamily: fontFamily,
                fontSize: 30,
                fontWeight: FontWeight.w500,
                letterSpacing: -1,
                height: 1.2,
                color: kPromoWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tagline() {
    return Positioned(
      left: 0,
      right: 0,
      top: 78,
      child: Center(
        child: Text(
          tagline,
          key: kPromoTaglineKey,
          maxLines: 1,
          softWrap: false,
          textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
          style: TextStyle(
            fontFamily: fontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.2,
            color: kPromoWhite,
          ),
        ),
      ),
    );
  }

  Widget _footerLine() {
    return Positioned(
      left: 0,
      right: 0,
      top: 101,
      child: Center(
        child: Text(
          footer,
          key: kPromoFooterKey,
          maxLines: 1,
          softWrap: false,
          textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
          style: TextStyle(
            fontFamily: fontFamily,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.2,
            color: const Color(0x99FFFFFF),
          ),
        ),
      ),
    );
  }

  Widget _phone(PromoPhoneSpec spec) {
    final double s = spec.width / 240;
    final double border = 5 * s;
    final double outerRadius = 44 * s;
    final double innerRadius = (44 - 5) * s;
    final double innerWidth = spec.width - border * 2;
    final double innerHeight = _imageHeight(spec.image, innerWidth);
    final double frameHeight = _imageHeight(spec.image, spec.width);

    final Widget frame = DecoratedBox(
      decoration: BoxDecoration(
        color: kPromoPhoneFrame,
        borderRadius: BorderRadius.circular(outerRadius),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: const Color(0x80000000),
            offset: Offset(0, 24 * s),
            blurRadius: 40 * s,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(border),
        child: Align(
          alignment: Alignment.topCenter,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(innerRadius),
            child: SizedBox(
              width: innerWidth,
              height: innerHeight,
              child: RawImage(
                image: spec.image,
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
              ),
            ),
          ),
        ),
      ),
    );

    return Positioned(
      left: spec.left,
      top: spec.top,
      width: spec.width,
      height: frameHeight,
      child: SizedBox(
        key: spec.phoneKey,
        width: spec.width,
        height: frameHeight,
        child: Transform.rotate(
          angle: spec.rotationDegrees * math.pi / 180,
          origin: Offset(spec.width / 2, spec.pivotY),
          child: frame,
        ),
      ),
    );
  }

  Widget _chip(PromoPhoneSpec spec) {
    return Positioned(
      left: spec.left,
      width: spec.width,
      bottom: kPromoHeight - (spec.top - 10),
      child: Center(
        child: Container(
          key: spec.chipKey,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0x1FFFFFFF),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0x47FFFFFF),
              width: 0.5,
            ),
          ),
          child: Text(
            spec.label,
            maxLines: 1,
            softWrap: false,
            textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
            style: TextStyle(
              fontFamily: fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w400,
              height: 1.2,
              color: kPromoWhite,
            ),
          ),
        ),
      ),
    );
  }
}
