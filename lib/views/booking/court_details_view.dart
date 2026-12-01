import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/catalog_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/court.dart';
import '../../models/pricing.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'booking_flow.dart';

/// Court details: photo carousel (court drawing + photo placeholders),
/// court tabs, 4 price bands, what's included, rules and location.
class CourtDetailsView extends StatefulWidget {
  const CourtDetailsView({super.key, required this.initialCourt});
  final Court initialCourt;
  @override
  State<CourtDetailsView> createState() => _CourtDetailsViewState();
}

class _CourtDetailsViewState extends State<CourtDetailsView> {
  late Court _court = widget.initialCourt;
  int _slide = 0;
  static const _slides = ['Court overview', 'Night lights', 'Lounge', 'Parking'];

  @override
  Widget build(BuildContext context) {
    final cat = context.watch<CatalogViewModel>();
    final p = cat.pricing;
    final t = context.ember;

    return EPage(
      body: ListView(padding: EdgeInsets.zero, children: [
        Stack(children: [
          SizedBox(
            height: 260,
            child: _slide == 0
                ? const CourtArt(height: 260)
                : OnSurface(
                    child: Builder(
                      builder: (c) => Container(
                        color: c.ember.track,
                        alignment: Alignment.center,
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.photo_outlined, size: 40, color: c.ember.muted),
                          const SizedBox(height: 8),
                          Text('[Photo: ${_slides[_slide]}]', style: TextStyle(color: c.ember.muted)),
                        ]),
                      ),
                    ),
                  ),
          ),
          Positioned(
            left: 12,
            top: 12,
            child: _Circle(icon: Icons.chevron_left, label: 'Back', onTap: () => Navigator.of(context).pop()),
          ),
          Positioned(
            right: 12,
            top: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(999)),
              child: Text('${_slide + 1} / ${_slides.length}', style: const TextStyle(color: Colors.white, fontSize: 12)),
            ),
          ),
          Positioned(
            left: 12,
            top: 108,
            child: _Circle(icon: Icons.chevron_left, label: 'Previous photo',
                onTap: () => setState(() => _slide = (_slide + _slides.length - 1) % _slides.length)),
          ),
          Positioned(
            right: 12,
            top: 108,
            child: _Circle(icon: Icons.chevron_right, label: 'Next photo', onTap: () => setState(() => _slide = (_slide + 1) % _slides.length)),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 12,
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var i = 0; i < _slides.length; i++)
                Container(
                  width: i == _slide ? 20 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(color: i == _slide ? t.accent : Colors.white54, borderRadius: BorderRadius.circular(4)),
                ),
            ]),
          ),
        ]),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            _CourtTabs(courts: cat.courts, selected: _court, onPick: (c) => setState(() => _court = c)),
            const SizedBox(height: 20),
            Text(_court.name, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: t.text)),
            const SizedBox(height: 8),
            Text(_court.description, style: TextStyle(fontSize: 15, height: 1.5, color: t.muted)),
            const SizedBox(height: 20),
            FlexGrid(columns: 2, children: [
              for (var i = 0; i < 4; i++)
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: t.border)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(Pricing.bands[i].label, style: TextStyle(fontSize: 12, color: t.muted)),
                    const SizedBox(height: 4),
                    Text('${peso(p.rates[i])} /hr', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: t.text)),
                  ]),
                ),
            ]),
            const SizedBox(height: 24),
            Text('What\'s included', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: t.text)),
            const SizedBox(height: 12),
            FlexGrid(columns: 2, runSpacing: 12, children: [
              for (final (icon, label) in [
                (Icons.roofing, 'Covered roof'),
                (Icons.lightbulb_outline, 'LED night lights'),
                (Icons.groups_outlined, 'Up to 4 players'),
                (Icons.local_parking, 'Free parking'),
                (Icons.water_drop_outlined, 'Water station'),
                (Icons.sports_tennis, 'Paddle rent ${peso(p.paddleFee)}'),
              ])
                Row(children: [
                  Icon(icon, size: 20, color: t.accent),
                  const SizedBox(width: 10),
                  Expanded(child: Text(label, style: TextStyle(fontSize: 14, color: t.text))),
                ]),
            ]),
            const SizedBox(height: 24),
            Text('Court rules', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: t.text)),
            const SizedBox(height: 10),
            for (final r in const [
              'Non-marking court shoes only.',
              'Check in at the desk 10 minutes early with your QR.',
              'Please end on time. The next group is waiting.',
              'Pay 50% down and upload your receipt to book. Pay the rest before your game.',
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('•  $r', style: TextStyle(fontSize: 14, height: 1.45, color: t.text2)),
              ),
            const SizedBox(height: 16),
            ECard(
              radius: 14,
              builder: (s) => Row(children: [
                Icon(Icons.place_outlined, color: s.accent),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Ember Pickleball', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
                    const SizedBox(height: 2),
                    Text('Sitio Kalubihan, [Barangay, City] · Open 6 AM–10 PM daily', style: TextStyle(fontSize: 13, color: s.muted)),
                  ]),
                ),
              ]),
            ),
          ]),
        ),
      ]),
      bottom: Row(children: [
        Builder(builder: (c) {
          final s = c.ember;
          return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('From', style: TextStyle(fontSize: 13, color: s.muted)),
            Text.rich(TextSpan(children: [
              TextSpan(text: peso(p.lowestRate()), style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: s.text)),
              TextSpan(text: ' /hr', style: TextStyle(fontSize: 13, color: s.muted)),
            ])),
          ]);
        }),
        const SizedBox(width: 16),
        Expanded(child: EButton('Book ${_court.name}', onPressed: () => startBooking(context, _court))),
      ]),
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
        color: Colors.black54,
        shape: const CircleBorder(),
        child: IconButton(tooltip: label, onPressed: onTap, icon: Icon(icon, color: Colors.white)),
      );
}

/// Court 1 | Court 2 segmented tabs (cream track, clay selected).
class _CourtTabs extends StatelessWidget {
  const _CourtTabs({required this.courts, required this.selected, required this.onPick});
  final List<Court> courts;
  final Court selected;
  final ValueChanged<Court> onPick;
  @override
  Widget build(BuildContext context) => CourtTabs(courts: courts, selectedId: selected.id, onPick: onPick);
}

/// Shared segmented court picker.
class CourtTabs extends StatelessWidget {
  const CourtTabs({super.key, required this.courts, required this.selectedId, required this.onPick});
  final List<Court> courts;
  final String selectedId;
  final ValueChanged<Court> onPick;

  @override
  Widget build(BuildContext context) => ECard(
        radius: 14,
        padding: const EdgeInsets.all(4),
        builder: (s) => Row(children: [
          for (final c in courts)
            Expanded(
              child: Semantics(
                selected: c.id == selectedId,
                button: true,
                child: Material(
                  color: c.id == selectedId ? s.accent : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => onPick(c),
                    child: SizedBox(
                      height: 44,
                      child: Center(
                        child: Text(c.name,
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: c.id == selectedId ? s.onAccent : s.text)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ]),
      );
}
