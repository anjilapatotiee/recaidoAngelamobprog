import 'package:catalog_app/components/product_card.dart';
import 'package:catalog_app/components/product_tile.dart';
import 'package:catalog_app/main.dart';
import 'package:catalog_app/pages/product_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Switches layout across breakpoints without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 700));
    await tester.pumpWidget(const MyApp());
    expect(find.byType(ProductTile), findsWidgets);
    expect(find.byType(ProductCard), findsNothing);

    await tester.binding.setSurfaceSize(const Size(600, 800));
    await tester.pumpAndSettle();
    expect(find.byType(ProductCard), findsWidgets);
    final grid2 = tester.widget<GridView>(find.byType(GridView));
    final delegate2 =
        grid2.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate2.crossAxisCount, 2);

    await tester.binding.setSurfaceSize(const Size(840, 800));
    await tester.pumpAndSettle();
    final grid3 = tester.widget<GridView>(find.byType(GridView));
    final delegate3 =
        grid3.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate3.crossAxisCount, 3);

    await tester.binding.setSurfaceSize(const Size(1400, 900));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('Navigates to detail screen and toggles theme', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);

    await tester.tap(find.text('Mt. Pico de Loro Day Hike'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailPage), findsOneWidget);
    expect(find.text('Day Hike'), findsOneWidget);
    expect(find.text('PHP 1499.00'), findsOneWidget);

    await tester.binding.setSurfaceSize(null);
  });
}
