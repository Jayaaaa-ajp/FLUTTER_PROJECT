import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/bookings_view_model.dart';
import '../../view_models/catalog_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/availability.dart';
import '../../models/booking.dart';
import '../../models/court.dart';
import '../booking/court_details_view.dart' show CourtTabs;
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';

/// BR-08: move a paid booking once, up to 24 hours before. Same length.
class RescheduleView extends StatefulWidget {
  const RescheduleView({super.key, required this.booking});
  final Booking booking;
  @override
  State<RescheduleView> createState() => _RescheduleViewState();
}

class _RescheduleViewState extends State<RescheduleView> {
  late Court _court;
  late DateTime _date = dateOnly(widget.booking.date);
  DayAvailability? _day;
  int? _start;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final courts = context.read<CatalogViewModel>().courts;
    _court = courts.firstWhere((c) => c.id == widget.booking.courtId, orElse: () => courts.first);
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    setState(() => _day = null);
    try {
      final d = await context.read<BookingsViewModel>().dayAvailability(_date);
      if (mounted) setState(() => _day = d);
    } catch (e) {
      if (mounted) toast(context, '$e');
    }
  }

  Future<void> _confirm() async {
    final b = widget.booking;
    final pricing = context.read<CatalogViewModel>().pricing;
    setState(() => _busy = true);
    final (refund, err) = await context.read<BookingsViewModel>().reschedule(b, pricing, courtId: _court.id, date: _date, startHour: _start!);
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      toast(context, err);
      _load();
      return;
    }
    final when = '${_court.name} · ${shortDate(_date)} · ${timeRange(_start!, b.hours)}';
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (ctx) => ResultScreen(
        icon: Icons.event_available,
        title: 'Booking moved',
        message: refund != null && refund > 0
            ? '$when. The new time costs less, so ${pesoExact(refund)} goes back to your account within 5–7 banking days.'
            : '$when. Your booking code and QR stay the same. You can\'t move it again.',
        primary: 'Done',
        onPrimary: () => Navigator.of(ctx).pop(),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    final cat = context.watch<CatalogViewModel>();
    final p = cat.pricing;
    final t = context.ember;
    final slots = _day?.slotsFor(courtId: _court.id, hours: b.hours, pricing: p) ?? const <Slot>[];
    final same = _start == b.startHour && _court.id == b.courtId && _date == dateOnly(b.date);
    final newPrice = _start == null ? 0 : p.courtTotal(_start!, b.hours);

    return EPage(
      title: 'Reschedule',
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        ECard(
          radius: 14,
          builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Now', style: TextStyle(fontSize: 13, color: s.muted)),
            const SizedBox(height: 2),
            Text('${b.courtName} · ${shortDate(b.date)} · ${b.timeText}',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
          ]),
        ),
        const SizedBox(height: 12),
        const NoteLine('You can move a booking once, up to 24 hours before. It stays the same length. '
            'If the new time costs more, you keep the price you paid.'),
        const SizedBox(height: 20),
        CourtTabs(courts: cat.courts, selectedId: _court.id, onPick: (c) => setState(() {
              _court = c;
              _start = null;
            })),
        const SizedBox(height: 20),
        const H2('New date', size: 16),
        const SizedBox(height: 12),
        DateStrip(
          start: dateOnly(DateTime.now()),
          selected: _date,
          onPick: (d) {
            _date = dateOnly(d);
            _start = null;
            _load();
          },
        ),
        const SizedBox(height: 20),
        H2('New start time · ${hoursLabel(b.hours)}', size: 16),
        const SizedBox(height: 12),
        if (_day == null)
          Padding(padding: const EdgeInsets.all(32), child: Center(child: CircularProgressIndicator(color: t.accent)))
        else
          FlexGrid(columns: 3, children: [
            for (final s in slots)
              Pill(
                hourLabel(s.hour),
                sub: s.isOpen ? peso(s.price) : s.state.label,
                radius: 12,
                height: 56,
                fontSize: 15,
                selected: _start == s.hour,
                disabled: !s.isOpen,
                onTap: s.isOpen ? () => setState(() => _start = s.hour) : null,
              ),
          ]),
      ]),
      bottom: EButton(
        _start == null ? 'Pick a new time' : same ? 'That\'s your current time' : 'Move to ${timeRange(_start!, b.hours)}',
        busy: _busy,
        onPressed: _start == null || same
            ? null
            : () async {
                final ok = await confirmDialog(
                  context,
                  title: 'Move your booking?',
                  message: 'New time: ${_court.name}, ${shortDate(_date)}, ${timeRange(_start!, b.hours)}'
                      '${newPrice < b.courtTotal ? '. You\'ll get ${pesoExact(b.courtTotal - newPrice)} back.' : '.'} '
                      'You can only do this once.',
                  confirm: 'Move booking',
                );
                if (ok) _confirm();
              },
      ),
    );
  }
}
