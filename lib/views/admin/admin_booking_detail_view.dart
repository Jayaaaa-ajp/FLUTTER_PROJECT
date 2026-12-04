import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/admin_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../../models/admin.dart';
import '../widgets/ember_ui.dart';

/// Admin · Booking details: payment status, 30-minute late rule, check-in,
/// cancel and refund.
class AdminBookingDetailView extends StatefulWidget {
  const AdminBookingDetailView({super.key, required this.bookingId});
  final String bookingId;

  @override
  State<AdminBookingDetailView> createState() => _AdminBookingDetailViewState();
}

class _AdminBookingDetailViewState extends State<AdminBookingDetailView> {
  AdminBookingDetail? _b;
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final b = await context.read<AdminViewModel>().booking(widget.bookingId);
      if (mounted) setState(() => _b = b);
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  Future<void> _run(Future<String?> Function() action, String done) async {
    setState(() => _busy = true);
    final err = await action();
    if (!mounted) return;
    setState(() => _busy = false);
    toast(context, err ?? done);
    if (err == null) await _load();
  }

  /// Pick why the payment isn't valid, confirm, then reject.
  Future<void> _reject() async {
    final b = _b!;
    const reasons = [
      'No payment received',
      "Amount on the receipt doesn't match",
      'Receipt is unclear or looks edited',
      'Paid to the wrong account',
    ];
    final reason = await showEmberSheet<String>(context, (ctx) {
      final s = ctx.ember;
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('Why is the payment not valid?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: s.text)),
        const SizedBox(height: 6),
        Text('${b.playerName} sees this reason. The hours open again for others.',
            style: TextStyle(fontSize: 13, color: s.muted)),
        const SizedBox(height: 12),
        for (final r in reasons)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: EButton(r, kind: BtnKind.outline, height: 48, fontSize: 14, onPressed: () => Navigator.of(ctx).pop(r)),
          ),
        EButton('Back', kind: BtnKind.ghost, height: 44, onPressed: () => Navigator.of(ctx).pop()),
      ]);
    });
    if (reason == null || !mounted) return;
    final a = context.read<AdminViewModel>();
    await _run(() => a.rejectPayment(b, reason), 'Payment rejected. ${b.playerName} was notified and the hours are open again.');
  }

  Future<void> _setPay(PayState s) async {
    final b = _b!;
    if (s == b.payState) return;
    final a = context.read<AdminViewModel>();
    if (s == PayState.cancelled) {
      final ok = await confirmDialog(
        context,
        title: 'Cancel this booking?',
        message: 'Use this if ${b.playerName} didn\'t pay the balance or didn\'t show up. '
            'There\'s no refund, and the hours open up for other players.',
        confirm: 'Cancel booking',
        danger: true,
      );
      if (!ok || !mounted) return;
    }
    await _run(() => a.setPayState(b, s), switch (s) {
      PayState.paid => '${b.playerName} is now fully paid.',
      PayState.pending => 'Back to 50% paid. Collect ${peso(b.total - b.downPayment)} in person.',
      PayState.cancelled => 'Booking cancelled.',
    });
  }

  Future<void> _cancelSheet() async {
    final b = _b!;
    final a = context.read<AdminViewModel>();
    var reason = 'Court repair';
    final go = await showEmberSheet<bool>(context, (ctx) {
      return StatefulBuilder(builder: (ctx, setSheet) {
        final s = ctx.ember;
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('Cancel this booking?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text)),
          const SizedBox(height: 8),
          Text(
            b.isWalkIn
                ? 'Refund ${peso(b.amountPaid)} in cash at the desk. Use this only when the court can\'t be used.'
                : '${firstName(b.playerName)} gets a full ${peso(b.amountPaid)} refund to ${b.payMethodLabel} and a '
                    'notification. Use this only when the court can\'t be used.',
            style: TextStyle(fontSize: 14, height: 1.45, color: s.muted),
          ),
          const SizedBox(height: 16),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final r in const ['Court repair', 'Power outage', 'Flooding'])
              Pill(r, selected: reason == r, onTap: () => setSheet(() => reason = r)),
          ]),
          const SizedBox(height: 16),
          EButton('Cancel and refund ${peso(b.amountPaid)}', kind: BtnKind.danger, height: 52,
              onPressed: () => Navigator.of(ctx).pop(true)),
          EButton('Keep booking', kind: BtnKind.ghost, height: 44, onPressed: () => Navigator.of(ctx).pop(false)),
        ]);
      });
    });
    if (go != true || !mounted) return;
    await _run(() => a.cancelAndRefund(b, reason), 'Cancelled. ${b.isWalkIn ? 'Refund the cash at the desk.' : '${b.playerName} was notified.'}');
  }

  @override
  Widget build(BuildContext context) {
    final b = _b;
    final t = context.ember;
    final a = context.read<AdminViewModel>();

    if (_error != null || b == null) {
      return EPage(
        title: 'Booking',
        body: Center(
          child: _error != null
              ? Padding(padding: const EdgeInsets.all(24), child: Text(_error!, style: TextStyle(color: t.text)))
              : CircularProgressIndicator(color: t.accent),
        ),
      );
    }

    final now = DateTime.now();
    final chip = b.statusChip;
    final (chipBg, chipFg) = switch (b.payState) {
      PayState.paid => (t.accent, t.onAccent),
      PayState.pending => (t.surface.accentSoft, t.surface.accentStrong),
      PayState.cancelled => (t.surface.dangerSoft, t.surface.danger),
    };
    final lockedHours = [for (var h = b.startHour; h < b.startHour + b.hours; h++) hourLabel(h)];

    return EPage(
      title: b.code,
      trailing: Chip2(chip, bg: chipBg, fg: chipFg),
      body: RefreshIndicator(
        color: t.surface.accent,
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            ECard(
              builder: (s) => Row(children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: s.primary,
                  child: Text(initials(b.playerName),
                      style: TextStyle(color: s.onPrimary, fontWeight: FontWeight.w700, fontSize: 16)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(b.playerName, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: s.text)),
                    const SizedBox(height: 2),
                    Text(
                      [if (b.maskedPhone.isNotEmpty) b.maskedPhone, if (b.isWalkIn) 'Walk-in' else if (b.email != null) b.email!]
                          .join(' · '),
                      style: TextStyle(fontSize: 13, color: s.muted),
                    ),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            // ---- Payment status ----
            _Outlined(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Caps('Payment status', bottom: 8),
                Row(children: [
                  for (final s in PayState.values) ...[
                    Pill(
                      switch (s) {
                        PayState.paid => 'Paid',
                        PayState.pending => 'Pending',
                        PayState.cancelled => 'Cancelled',
                      },
                      selected: b.payState == s,
                      expand: true,
                      radius: 10,
                      height: 44,
                      disabled: _busy || (!b.isActive && s != PayState.cancelled) || (b.isWalkIn && s == PayState.pending),
                      onTap: () => _setPay(s),
                    ),
                    if (s != PayState.cancelled) const SizedBox(width: 6),
                  ],
                ]),
                const SizedBox(height: 8),
                Text(
                  switch (b.payState) {
                    PayState.paid => b.isWalkIn
                        ? 'Paid in full at the counter (${b.payMethodLabel}).'
                        : b.payOption == 'half'
                            ? 'Online 50% plus the other 50% paid in person. Nothing left to collect.'
                            : 'Paid in full online. Nothing left to collect.',
                    PayState.pending =>
                      'Only the ${peso(b.amountPaid)} down payment is in. Collect the other ${peso(b.balance)} in person, then tap Paid.',
                    PayState.cancelled => switch (b.status) {
                        'no_show' => 'Auto-cancelled: the player was 30 minutes late and did not check in.',
                        'rejected' => 'Payment rejected${b.cancelReason != null ? ': ${b.cancelReason}' : ''}. The hours were opened again.',
                        'refunded' => 'Cancelled by Pickleball App. ${peso(b.amountPaid)} refunded.',
                        _ => 'Booking cancelled${b.cancelReason != null ? ' · ${b.cancelReason}' : ''}.',
                      },
                  },
                  style: TextStyle(fontSize: 13, height: 1.45, color: t.muted),
                ),
              ]),
            ),
            if (b.receiptUrl != null) ...[
              const SizedBox(height: 16),
              _Outlined(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Caps('Payment receipt', bottom: 8),
                  Row(children: [
                    Icon(Icons.receipt_long_outlined, color: t.accent),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        b.receiptCheckedAt == null
                            ? '${b.payMethodLabel} receipt for ${peso(b.amountPaid)} · waiting for your approval. '
                                'The hours are reserved until you decide.'
                            : 'Approved ${dateTimeShort(b.receiptCheckedAt!)}',
                        style: TextStyle(fontSize: 13, color: t.text2),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  EButton('View receipt photo', kind: BtnKind.outline, icon: Icons.image_outlined, height: 44, fontSize: 13,
                      onPressed: () => showPhotoSheet(context, title: 'Receipt · ${b.code}', load: () => a.receiptImage(b.id))),
                  if (b.receiptCheckedAt == null && b.status == 'paid') ...[
                    const SizedBox(height: 10),
                    Row(children: [
                      Expanded(
                        child: EButton('Reject', kind: BtnKind.dangerGhost, icon: Icons.close, height: 46, fontSize: 14,
                            onPressed: _busy ? null : _reject),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 2,
                        child: EButton('Approve booking', icon: Icons.verified_outlined, height: 46, fontSize: 14,
                            onPressed: _busy
                                ? null
                                : () => _run(() => a.approvePayment(b), 'Approved. ${b.playerName} now has the QR pass.')),
                      ),
                    ]),
                  ],
                ]),
              ),
            ],
            if (!b.isWalkIn) ...[
              const SizedBox(height: 16),
              // ---- 30-minute late rule (BR-11) ----
              Container(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                decoration: BoxDecoration(
                  color: b.lateNotice ? t.surface.accentSoft : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: b.lateNotice ? t.surface.accentBorder : t.border),
                ),
                child: OnSurfaceIfLate(
                  late: b.lateNotice,
                  child: Builder(builder: (c) {
                    final x = c.ember;
                    final deadline = hourLabel(b.startHour).replaceFirst(' ', ':30 ');
                    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      const Caps('30-minute late rule', bottom: 8),
                      Text(
                        b.status == 'no_show'
                            ? 'Auto-cancelled: the player was 30 minutes late and did not check in.'
                            : b.lateNotice
                                ? '${firstName(b.playerName)} said they will be late (sent more than 1 hour before). Keep the court for them.'
                                : b.isCheckedIn
                                    ? 'Player is checked in.'
                                    : 'If ${firstName(b.playerName)} is not checked in by $deadline (30 minutes after the start), '
                                        'the booking can be cancelled and the court opened for walk-ins.',
                        style: TextStyle(fontSize: 13, height: 1.45, color: x.text2),
                      ),
                      if (b.status == 'paid' && !b.lateNotice) ...[
                        const SizedBox(height: 8),
                        EButton(
                          b.canNoShow(now) ? 'Player is 30 min late · auto-cancel now' : 'Available from $deadline',
                          kind: BtnKind.dangerGhost,
                          height: 44,
                          fontSize: 13,
                          onPressed: !_busy && b.canNoShow(now)
                              ? () async {
                                  final ok = await confirmDialog(context,
                                      title: 'Auto-cancel for lateness?',
                                      message:
                                          '${b.playerName} is 30 minutes late and not checked in. No refund; the court opens for walk-ins.',
                                      confirm: 'Auto-cancel',
                                      danger: true);
                                  if (ok) await _run(() => a.noShow(b), 'Booking auto-cancelled. ${b.playerName} was notified.');
                                }
                              : null,
                        ),
                      ],
                    ]);
                  }),
                ),
              ),
            ],
            const SizedBox(height: 16),
            _Outlined(
              child: Column(children: [
                Row(children: [
                  Expanded(child: _Field('Court', b.courtName)),
                  Expanded(child: _Field('Date', shortDate(b.date))),
                ]),
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(child: _Field('Time', '${timeRange(b.startHour, b.hours)} · ${b.hours} hr${b.hours > 1 ? 's' : ''}')),
                  Expanded(child: _Field('Players', '${b.players} · ${b.paddles == 0 ? 'no rentals' : '${b.paddles} paddles'}')),
                ]),
                if (b.note != null && b.note!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Align(alignment: Alignment.centerLeft, child: _Field('Note for the desk', b.note!)),
                ],
                const SizedBox(height: 12),
                Divider(color: t.border),
                const SizedBox(height: 8),
                Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Paid with ${b.payMethodLabel}', style: TextStyle(fontSize: 12, color: t.muted)),
                      Text(
                        [b.receiptNo, if (b.paidAt != null) dateTimeShort(b.paidAt!)].whereType<String>().join(' · '),
                        style: TextStyle(fontSize: 13, color: t.muted),
                      ),
                    ]),
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text(peso(b.total), style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: t.text)),
                    if (b.balance > 0 && b.isActive)
                      Text('${peso(b.balance)} due', style: TextStyle(fontSize: 12, color: t.accent)),
                  ]),
                ]),
              ]),
            ),
            if (b.isActive && b.hours > 1) ...[
              const SizedBox(height: 16),
              ECard(
                radius: 14,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                builder: (s) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.lock_outline, size: 18, color: s.accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${lockedHours.join(lockedHours.length == 2 ? ' and ' : ', ')} on ${b.courtName} are '
                      '${lockedHours.length == 2 ? 'both' : 'all'} locked to this booking. No one else can book them.',
                      style: TextStyle(fontSize: 13, height: 1.45, color: s.muted),
                    ),
                  ),
                ]),
              ),
            ],
            const SizedBox(height: 20),
            const H2('Activity'),
            const SizedBox(height: 12),
            if (b.paidAt != null)
              _Activity(b.isWalkIn ? 'Walk-in saved at the desk' : 'Paid and booked',
                  '${dateTimeShort(b.paidAt!)} · ${b.isWalkIn ? 'by owner' : 'by customer'}'),
            if (b.receiptCheckedAt != null) _Activity('Receipt checked', '${dateTimeShort(b.receiptCheckedAt!)} · by owner'),
            if (b.balancePaidAt != null) _Activity('Balance paid in person', '${dateTimeShort(b.balancePaidAt!)} · by owner'),
            if (b.checkedInAt != null) _Activity('Checked in at the desk', '${dateTimeShort(b.checkedInAt!)} · by owner'),
            if (b.cancelledAt != null)
              _Activity(
                switch (b.status) {
                  'refunded' => 'Cancelled by Pickleball App · full refund sent',
                  'no_show' => 'Auto-cancelled · 30 minutes late',
                  'rejected' => 'Payment rejected',
                  _ => 'Cancelled',
                },
                '${dateTimeShort(b.cancelledAt!)}${b.cancelReason != null ? ' · reason: ${b.cancelReason}' : ''}',
                danger: true,
              ),
          ],
        ),
      ),
      bottom: !b.isActive
          ? null
          : Column(mainAxisSize: MainAxisSize.min, children: [
              if (b.receiptToCheck && !b.isCheckedIn)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('Approve the payment above before checking in.',
                      textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: context.ember.muted)),
                ),
              EButton(
                b.isCheckedIn ? 'Undo check-in' : 'Check in player',
                kind: b.isCheckedIn ? BtnKind.outline : BtnKind.ok,
                icon: Icons.check,
                busy: _busy,
                onPressed: b.receiptToCheck && !b.isCheckedIn ? null : () => _run(
                  () => b.isCheckedIn ? a.undoCheckIn(b.id) : a.checkIn(b.id),
                  b.isCheckedIn ? 'Check-in undone.' : '${b.playerName} checked in.',
                ),
              ),
              EButton('Cancel (court problem) and refund',
                  kind: BtnKind.dangerGhost, height: 48, onPressed: _busy ? null : _cancelSheet),
            ]),
    );
  }
}

class OnSurfaceIfLate extends StatelessWidget {
  const OnSurfaceIfLate({super.key, required this.late, required this.child});
  final bool late;
  final Widget child;
  @override
  Widget build(BuildContext context) => late ? OnSurface(child: child) : child;
}

/// Outlined (transparent) box on the court, like the design's bordered groups.
class _Outlined extends StatelessWidget {
  const _Outlined({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: context.ember.border)),
        child: child,
      );
}

class _Field extends StatelessWidget {
  const _Field(this.label, this.value);
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: TextStyle(fontSize: 12, color: t.muted)),
      const SizedBox(height: 4),
      Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: t.text)),
    ]);
  }
}

class _Activity extends StatelessWidget {
  const _Activity(this.title, this.sub, {this.danger = false});
  final String title;
  final String sub;
  final bool danger;
  @override
  Widget build(BuildContext context) {
    final t = context.ember;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          margin: const EdgeInsets.only(top: 5),
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: danger ? t.danger : t.accent, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: TextStyle(fontSize: 14, color: t.text)),
            Text(sub, style: TextStyle(fontSize: 12, color: t.muted2)),
          ]),
        ),
      ]),
    );
  }
}
