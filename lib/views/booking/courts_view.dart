import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/app_config.dart';
import '../../view_models/catalog_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'booking_flow.dart';
import 'court_details_view.dart';

/// Book tab: both courts with today's open hours.
class CourtsView extends StatelessWidget {
  const CourtsView({super.key});

  @override
  Widget build(BuildContext context) {
    final cat = context.watch<CatalogViewModel>();
    final t = context.ember;
    final today = dateOnly(DateTime.now());
    final day = cat.dayFor(today);

    return RefreshIndicator(
      color: t.surface.accent,
      onRefresh: () => cat.refreshDay(today),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          Text('Book a court', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: t.text)),
          const SizedBox(height: 4),
          Text(AppConfig.venue, style: TextStyle(fontSize: 14, color: t.muted)),
          const SizedBox(height: 20),
          ECard(
            radius: 14,
            builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.credit_card, color: s.accent),
              const SizedBox(width: 12),
              Expanded(
                child: Text.rich(TextSpan(style: TextStyle(fontSize: 14, height: 1.45, color: s.muted), children: [
                  TextSpan(text: 'Pay 50% online to book. ', style: TextStyle(fontWeight: FontWeight.w600, color: s.text)),
                  const TextSpan(text: 'Upload your receipt and the slot is yours. Pay the rest before you play.'),
                ])),
              ),
            ]),
          ),
          const SizedBox(height: 20),
          for (final c in cat.courts) ...[
            ECard(
              radius: 20,
              padding: EdgeInsets.zero,
              builder: (s) {
                final open = day?.openHours(c.id, cat.pricing).length;
                return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  InkWell(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CourtDetailsView(initialCourt: c))),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      CourtArt(height: 150, badge: open == null ? null : (open == 0 ? 'Full today' : '$open hours open today')),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [
                            Expanded(child: Text(c.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text))),
                            Text.rich(TextSpan(style: TextStyle(fontSize: 14, color: s.muted), children: [
                              const TextSpan(text: 'from '),
                              TextSpan(text: peso(cat.pricing.lowestRate()), style: TextStyle(fontWeight: FontWeight.w700, color: s.text)),
                              const TextSpan(text: '/hr'),
                            ])),
                          ]),
                          const SizedBox(height: 6),
                          Text(c.description, style: TextStyle(fontSize: 14, height: 1.4, color: s.muted)),
                        ]),
                      ),
                    ]),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(children: [
                      Expanded(
                        child: EButton('Details', kind: BtnKind.outline, height: 48, fontSize: 15,
                            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CourtDetailsView(initialCourt: c)))),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: EButton('See times', height: 48, fontSize: 15, onPressed: () => startBooking(context, c))),
                    ]),
                  ),
                ]);
              },
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }
}
