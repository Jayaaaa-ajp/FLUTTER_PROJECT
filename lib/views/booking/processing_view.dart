import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../view_models/booking_flow_view_model.dart';
import '../../view_models/shell_view_model.dart';
import '../../core/ember_tokens.dart';
import '../../core/formatters.dart';
import '../help/report_problem_view.dart';
import '../widgets/customer_ui.dart';
import '../widgets/ember_ui.dart';
import 'booking_flow.dart';

/// "Checking your payment" → submits the receipt, then "Down payment received".
class ProcessingView extends StatefulWidget {
  const ProcessingView({super.key});
  @override
  State<ProcessingView> createState() => _ProcessingViewState();
}

class _ProcessingViewState extends State<ProcessingView> {
  int _step = 1;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _run());
  }

  Future<void> _run() async {
    final flow = context.read<BookingFlowViewModel>();
    final ok = await flow.submit();
    if (!mounted) return;
    if (!ok) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider.value(value: flow, child: const PaymentFailedView()),
      ));
      return;
    }
    setState(() => _step = 2);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      setState(() {
        _step = 3;
        _done = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final flow = context.watch<BookingFlowViewModel>();
    final t = context.ember;
    final full = flow.payFull;
    final steps = ['Receipt uploaded', 'Payment sent to Pickleball App', '${flow.draft?.court.name ?? 'Court'} reserved for you'];
    return PopScope(
      canPop: false,
      child: EPage(
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            const Spacer(),
            if (_done)
              const RoundIcon(Icons.hourglass_top_rounded)
            else
              SizedBox(width: 88, height: 88, child: CircularProgressIndicator(strokeWidth: 5, color: t.accent, backgroundColor: t.track)),
            const SizedBox(height: 24),
            Text(_done ? 'Payment sent' : 'Sending your payment',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: t.text)),
            const SizedBox(height: 8),
            Text(
              _done
                  ? full
                      ? "${pesoExact(flow.payNow)} sent. You're not booked yet: your time is reserved while Pickleball App checks your receipt."
                      : "${pesoExact(flow.payNow)} (50%) sent. You're not booked yet: your time is reserved while Pickleball App checks your receipt."
                  : "We're sending your ${pesoExact(flow.payNow)} receipt to Pickleball App.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, height: 1.45, color: t.muted),
            ),
            const SizedBox(height: 24),
            ECard(
              builder: (s) => Column(children: [
                for (var i = 0; i < steps.length; i++)
                  Padding(
                    padding: EdgeInsets.only(bottom: i < steps.length - 1 ? 14 : 0),
                    child: Row(children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: i < _step ? s.accent : Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(color: i < _step ? s.accent : s.border, width: 2),
                        ),
                        child: i < _step ? Icon(Icons.check, size: 16, color: s.onAccent) : null,
                      ),
                      const SizedBox(width: 14),
                      Text(steps[i], style: TextStyle(fontSize: 15, color: i < _step ? s.text : s.muted2)),
                    ]),
                  ),
              ]),
            ),
            const Spacer(flex: 2),
            if (_done)
              EButton('See my booking', onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (_) => ChangeNotifierProvider.value(value: flow, child: const BookingConfirmedView()),
                  )))
            else
              Text('Please don\'t close the app.', style: TextStyle(fontSize: 13, color: t.muted)),
          ]),
        ),
      ),
    );
  }
}

/// "You're booked!" with the QR pass.
class BookingConfirmedView extends StatelessWidget {
  const BookingConfirmedView({super.key});

  @override
  Widget build(BuildContext context) {
    final flow = context.read<BookingFlowViewModel>();
    final d = flow.draft!;
    final t = context.ember;
    final email = context.read<AuthViewModel>().user?.email ?? 'your email';
    return PopScope(
      canPop: false,
      child: EPage(
        body: ListView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          children: [
            const Center(child: RoundIcon(Icons.hourglass_top_rounded, size: 72)),
            const SizedBox(height: 16),
            Center(child: Text('Waiting for approval', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: t.text))),
            const SizedBox(height: 6),
            Center(
              child: Text("Your time is reserved. We'll notify you once Pickleball App approves your payment. Signed in as $email",
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: t.muted)),
            ),
            const SizedBox(height: 24),
            ECard(
              radius: 20,
              padding: EdgeInsets.zero,
              builder: (s) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                PendingApprovalCard(code: d.code!, big: true),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(children: [
                    FlexGrid(columns: 2, runSpacing: 16, children: [
                      _Field('Court', d.court.name),
                      _Field('Date', shortDate(d.date)),
                      _Field('Time', timeRange(d.startHour, d.hours)),
                      _Field('Players', '${d.players} · ${d.paddles == 0 ? 'no rentals' : '${d.paddles} paddles'}'),
                    ]),
                    Divider(height: 32, color: s.border),
                    Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('${flow.payFull ? 'Full payment' : '50% down payment'} · ${flow.method.label}',
                              style: TextStyle(fontSize: 13, color: s.muted)),
                          const SizedBox(height: 2),
                          Text(flow.payFull ? 'Nothing to pay at the court' : 'Balance ${pesoExact(flow.balance)} before your game',
                              style: TextStyle(fontSize: 13, color: s.muted)),
                        ]),
                      ),
                      Text(pesoExact(flow.payNow), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: s.text)),
                    ]),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 24),
            EButton('Go to My bookings', onPressed: () => finishFlow(context, ShellTab.bookings)),
            const SizedBox(height: 8),
            EButton('Back to home', kind: BtnKind.ghost, height: 48, onPressed: () => finishFlow(context, ShellTab.home)),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field(this.label, this.value);
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    final s = context.ember;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: TextStyle(fontSize: 13, color: s.muted)),
      const SizedBox(height: 2),
      Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: s.text)),
    ]);
  }
}

/// Payment didn't go through (hold expired or network).
class PaymentFailedView extends StatelessWidget {
  const PaymentFailedView({super.key});

  @override
  Widget build(BuildContext context) {
    final flow = context.read<BookingFlowViewModel>();
    final d = flow.draft;
    final expired = flow.holdExpired || (flow.error ?? '').contains('hold ran out');
    return ResultScreen(
      icon: Icons.close_rounded,
      filled: false,
      danger: true,
      title: 'Payment didn\'t go through',
      message: expired
          ? 'Your 10-minute hold ran out, so the court is not booked. If you already sent money, report it and the owner will refund it.'
          : (flow.error ?? 'We couldn\'t send your receipt. Your court is not booked yet. Check your internet and try again.'),
      extra: d == null
          ? null
          : ECard(
              builder: (s) => Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('${d.court.name} · ${shortDate(d.date)}', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: s.text)),
                    const SizedBox(height: 2),
                    Text('${timeRange(d.startHour, d.hours)} · ${pesoExact(flow.payNow)}', style: TextStyle(fontSize: 13, color: s.muted)),
                  ]),
                ),
                Chip2(expired ? 'Expired' : 'Held ${countdown(flow.holdLeft)}', bg: s.accentSoft, fg: s.accentStrong),
              ]),
            ),
      primary: expired ? 'Pick a new time' : 'Try again',
      onPrimary: () {
        final nav = Navigator.of(context)..pop();
        if (expired) {
          nav
            ..pop()
            ..pop();
        }
      },
      secondary: 'Report a payment problem',
      onSecondary: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReportProblemView(category: 'payment'))),
    );
  }
}
