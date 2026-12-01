import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import 'admin_booking_detail_view.dart';
import 'admin_shell.dart';
import '../widgets/ember_ui.dart';

class AdminBookingsView extends StatefulWidget {
  const AdminBookingsView({super.key});
  @override
  State<AdminBookingsView> createState() => _AdminBookingsViewState();
}

class _AdminBookingsViewState extends State<AdminBookingsView> {
  final _q = TextEditingController();

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = context.watch<AdminViewModel>();
    final t = context.ember;
    final list = a.visibleBookings;
    final s = t.surface;

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(child: Text('Bookings', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: t.text))),
            Text('${list.length} shown', style: TextStyle(fontSize: 13, color: t.muted)),
          ]),
          const SizedBox(height: 12),
          TextField(
            controller: _q,
            onChanged: a.setQuery,
            style: TextStyle(color: s.text, fontSize: 15),
            decoration: InputDecoration(
              hintText: 'Name, code or court',
              hintStyle: TextStyle(color: s.faint),
              prefixIcon: Icon(Icons.search, color: s.muted),
              filled: true,
              fillColor: s.card,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: s.border)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: s.border)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: s.accent)),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              for (final (f, label) in [
                (BookingFilter.today, 'Today'),
                (BookingFilter.upcoming, 'Upcoming'),
                (BookingFilter.receipts, 'To approve · ${a.receiptsToCheck}'),
                (BookingFilter.cancelled, 'Cancelled'),
              ]) ...[
                Pill(label, selected: a.filter == f, height: 38, onTap: () => a.setFilter(f)),
                const SizedBox(width: 8),
              ],
            ]),
          ),
        ]),
      ),
      Expanded(
        child: RefreshIndicator(
          color: s.accent,
          onRefresh: a.loadAll,
          child: list.isEmpty
              ? ListView(children: [
                  Padding(
                    padding: const EdgeInsets.all(48),
                    child: Text(
                      a.query.isEmpty
                          ? switch (a.filter) {
                              BookingFilter.receipts => 'No payments waiting for approval.',
                              BookingFilter.cancelled => 'No cancelled bookings.',
                              _ => 'No bookings here yet.',
                            }
                          : 'No bookings match "${a.query}".',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: t.muted),
                    ),
                  ),
                ])
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (_, i) => _Row(list[i]),
                ),
        ),
      ),
    ]);
  }
}

class _Row extends StatelessWidget {
  const _Row(this.b);
  final AdminBookingRow b;

  @override
  Widget build(BuildContext context) {
    final today = b.date == dateOnly(DateTime.now());
    return ECard(
      radius: 14,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      onTap: () => openAdmin(context, AdminBookingDetailView(bookingId: b.id)),
      builder: (s) {
        final label = b.statusLabel;
        final (bg, fg) = switch (label) {
          'Paid' => (s.accent, s.onAccent),
          'Pending · 50%' => (s.accentSoft, s.accentStrong),
          'Checked in' => (s.okSoft, s.ok),
          'Cancelled' || 'No-show' => (s.dangerSoft, s.danger),
          'Refunded' => (s.accentSoft2, s.accentStrong),
          _ => (s.track, s.muted),
        };
        return Row(children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: s.track,
            child: Text(initials(b.playerName), style: TextStyle(color: s.accent, fontWeight: FontWeight.w700, fontSize: 14)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(b.playerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
              const SizedBox(height: 2),
              Text('${today ? 'Today' : shortDate(b.date)} · ${timeRange(b.startHour, b.hours)} · ${b.courtName}',
                  style: TextStyle(fontSize: 13, color: s.muted)),
              const SizedBox(height: 2),
              Text(
                '${b.code} · ${peso(b.total)}${b.source == 'walk_in' ? ' · Walk-in' : ''}${b.receiptToCheck ? ' · Needs approval' : ''}',
                style: TextStyle(fontSize: 12, color: b.receiptToCheck ? s.accent : s.muted2),
              ),
            ]),
          ),
          const SizedBox(width: 8),
          Chip2(label, bg: bg, fg: fg),
        ]);
      },
    );
  }
}
