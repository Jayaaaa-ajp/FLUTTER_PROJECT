import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/bookings_view_model.dart';
import '../../view_models/shell_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/booking.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'booking_details_view.dart';

/// My bookings tab: Upcoming | Past, search, booking cards.
class MyBookingsView extends StatefulWidget {
  const MyBookingsView({super.key});
  @override
  State<MyBookingsView> createState() => _MyBookingsViewState();
}

class _MyBookingsViewState extends State<MyBookingsView> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<BookingsViewModel>();
    final t = context.ember;
    final list = c.visible;

    Widget content;
    if (c.loading && !c.loadedOnce) {
      content = ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        for (var i = 0; i < 3; i++) ...[
          const Skeleton(height: 112, radius: 16),
          const SizedBox(height: 12),
        ],
      ]);
    } else if (c.error != null && !c.loadedOnce) {
      content = ListView(children: [
        const SizedBox(height: 80),
        EmptyBlock(
          icon: Icons.wifi_off_rounded,
          title: 'Can\'t load your bookings',
          message: 'Check your internet and try again.',
          action: 'Try again',
          outline: true,
          onAction: c.load,
        ),
      ]);
    } else if (list.isEmpty) {
      content = ListView(children: [
        const SizedBox(height: 60),
        if (c.query.isNotEmpty)
          EmptyBlock(icon: Icons.search_off, title: 'No matches', message: 'No booking matches "${c.query}". Try a code like EMB-0612.')
        else if (c.showPast)
          const EmptyBlock(icon: Icons.history, title: 'No past games yet', message: 'Games you\'ve played or cancelled show up here.')
        else
          EmptyBlock(
            icon: Icons.event_available_outlined,
            title: 'No bookings yet',
            message: 'Pick a court and a time. It only takes a minute.',
            action: 'Book a court',
            onAction: () => context.read<ShellViewModel>().go(ShellTab.book),
          ),
      ]);
    } else {
      content = ListView.separated(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        itemCount: list.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (_, i) => BookingCard(
          booking: list[i],
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => BookingDetailsView(bookingId: list[i].id))),
        ),
      );
    }

    return EPage(
      title: 'My bookings',
      back: false,
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
          child: Column(children: [
            ECard(
              radius: 14,
              padding: const EdgeInsets.all(4),
              builder: (s) => Row(children: [
                for (final (past, label) in [(false, 'Upcoming'), (true, 'Past')])
                  Expanded(
                    child: Material(
                      color: c.showPast == past ? s.accent : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => c.setShowPast(past),
                        child: SizedBox(
                          height: 40,
                          child: Center(
                            child: Text(label,
                                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: c.showPast == past ? s.onAccent : s.text)),
                          ),
                        ),
                      ),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _search,
              onChanged: c.setQuery,
              style: TextStyle(color: t.text),
              decoration: InputDecoration(
                hintText: 'Search by code, court or date',
                prefixIcon: Icon(Icons.search, color: t.muted),
                suffixIcon: c.query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear',
                        icon: Icon(Icons.close, color: t.muted),
                        onPressed: () {
                          _search.clear();
                          c.setQuery('');
                        },
                      ),
              ),
            ),
          ]),
        ),
        Expanded(child: RefreshIndicator(color: t.accent, onRefresh: c.load, child: content)),
      ]),
    );
  }
}

/// Booking card: mini court, court, date, time, status.
class BookingCard extends StatelessWidget {
  const BookingCard({super.key, required this.booking, required this.onTap});
  final Booking booking;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = booking;
    return ECard(
      onTap: onTap,
      builder: (s) => Row(children: [
        const CourtArt(height: 56, mini: true),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(b.courtName, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: s.text))),
              StatusChip(booking: b),
            ]),
            const SizedBox(height: 4),
            Text('${shortDate(b.date)} · ${b.timeText}', style: TextStyle(fontSize: 14, color: s.text2)),
            const SizedBox(height: 4),
            Text(
              b.lateNotice && b.status == 'paid' ? '${b.code} · You said you\'ll be late' : '${b.code} · ${pesoExact(b.total)}',
              style: TextStyle(fontSize: 13, color: b.lateNotice && b.status == 'paid' ? lateColor(context) : s.muted),
            ),
          ]),
        ),
        const SizedBox(width: 4),
        Icon(Icons.chevron_right, color: s.faint),
      ]),
    );
  }
}

/// Warm amber used for "I'll be late".
Color lateColor(BuildContext context) => context.ember.isDark ? const Color(0xFFD08B2C) : const Color(0xFFB8731C);

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.booking});
  final Booking booking;
  @override
  Widget build(BuildContext context) {
    final s = context.ember;
    final l = booking.statusLabel;
    final (bg, fg) = switch (l) {
      'Paid' || 'Checked in' => (s.okSoft, s.ok),
      '50% paid' || 'On hold' || 'Refund pending' || 'Waiting for approval' => (s.accentSoft, s.accentStrong),
      'Cancelled' || 'Auto-cancelled' || 'Expired' || 'Payment rejected' => (s.dangerSoft, s.danger),
      _ => (s.track, s.muted),
    };
    return Chip2(l, bg: bg, fg: fg);
  }
}
