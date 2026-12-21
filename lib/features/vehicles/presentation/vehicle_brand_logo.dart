import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../data/vehicle_catalog.dart';

class VehicleBrandLogo extends StatelessWidget {
  const VehicleBrandLogo({super.key, required this.brand, this.size = 44});

  final String brand;
  final double size;

  @override
  Widget build(BuildContext context) => FutureBuilder<void>(
    future: VehicleCatalog.ensureBrandLogoIndex(),
    builder: (context, snapshot) {
      final url = VehicleCatalog.brandLogoUrl(brand);
      final fallback = Center(
        child: Text(
          brand.isEmpty ? '?' : brand.characters.first.toUpperCase(),
          style: TextStyle(
            fontSize: size * .42,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF344456),
          ),
        ),
      );
      return Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(size * .17),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE7EBF0)),
        ),
        child: url == null
            ? fallback
            : url.endsWith('.svg')
            ? SvgPicture.network(
                url,
                fit: BoxFit.contain,
                placeholderBuilder: (_) => fallback,
                errorBuilder: (_, _, _) => fallback,
              )
            : Image.network(
                url,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => fallback,
              ),
      );
    },
  );
}
