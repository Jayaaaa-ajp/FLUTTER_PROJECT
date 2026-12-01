// Renders every admin screen at the design's phone size (390 × 844) in light
// and dark mode with sample data. Fails on layout overflow or build errors.
import 'package:ember_app/view_models/admin_view_model.dart';
import 'package:ember_app/view_models/admin_lock_view_model.dart';
import 'package:ember_app/view_models/auth_view_model.dart';
import 'package:ember_app/view_models/theme_view_model.dart';
import 'package:ember_app/core/ember_tokens.dart';
import 'package:ember_app/core/formatters.dart';
import 'package:ember_app/models/admin.dart';
import 'package:ember_app/models/app_user.dart';
import 'package:ember_app/models/court.dart';
import 'package:ember_app/models/pricing.dart';
import 'package:ember_app/data/repositories/admin_repository.dart';
import 'package:ember_app/data/services/auth_service.dart';
import 'package:ember_app/data/repositories/ember_repository.dart';
import 'package:ember_app/views/admin/admin_booking_detail_view.dart';
import 'package:ember_app/views/admin/admin_pin_view.dart';
import 'package:ember_app/views/admin/admin_shell.dart';
import 'package:ember_app/views/admin/announce_view.dart';
import 'package:ember_app/views/admin/block_time_view.dart';
import 'package:ember_app/views/admin/open_play_view.dart';
import 'package:ember_app/views/admin/prices_view.dart';
import 'package:ember_app/views/admin/refunds_view.dart';
import 'package:ember_app/views/admin/reports_view.dart';
import 'package:ember_app/views/admin/summary_view.dart';
import 'package:ember_app/views/admin/walk_in_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());

AdminSlotBooking slot(String court, int start, int hours, String name,
        {String status = 'paid', int? paid, String source = 'online', DateTime? holdUntil}) =>
    AdminSlotBooking(
      id: '$court-$start',
      code: 'EMB-1104-00$start',
      courtId: court,
      startHour: start,
      hours: hours,
      players: 4,
      paddles: 0,
      total: 450 * hours,
      amountPaid: paid ?? 450 * hours,
      payOption: paid == null ? 'full' : 'half',
      payMethod: source == 'walk_in' ? 'cash' : 'gcash',
      status: status,
      holdExpiresAt: holdUntil ?? DateTime(2000),
      source: source,
      userId: source == 'walk_in' ? null : 'u$start',
      playerName: name,
      phone: '+63 917 555 01$start',
      receiptUrl: paid == null ? null : 'receipt.jpg',
      receiptCheckedAt: null,
      lateNotice: false,
    );

AdminDaySchedule sampleDay(DateTime d) => AdminDaySchedule(
      date: dateOnly(d),
      bookings: [
        slot('c1', 18, 2, 'Andrea Villanueva', paid: 450),
        slot('c2', 19, 1, 'Kim Dela Cruz'),
        slot('c2', 21, 1, 'Joshua Tan', source: 'walk_in'),
        slot('c1', 21, 1, 'Someone', status: 'holding', holdUntil: DateTime.now().add(const Duration(minutes: 5))),
      ],
      blocked: const [AdminBlocked('x1', 'c2', 20, 'maintenance'), AdminBlocked('x2', 'c1', 16, 'open_play', openPlayId: 'op')],
      queue: [
        QueuedPlayer('q1', 'Ana Reyes', null, 2, DateTime.now()),
        QueuedPlayer('q2', 'Ben Cruz', null, 1, DateTime.now()),
      ],
    );

class FakeAdminRepo implements AdminRepository {
  @override
  Future<AdminDaySchedule> day(DateTime date) async => sampleDay(date);
  @override
  Future<List<ClosedHour>> closedHours() async => [
        ClosedHour('x1', today, 20, 'maintenance', 'c2', 'Court 2', false),
        ClosedHour('x2', today.add(const Duration(days: 2)), 16, 'open_play', 'c1', 'Court 1', true),
      ];
  @override
  Future<List<OpenPlaySession>> openPlays() async => [
        OpenPlaySession(
          id: 'op', date: today.add(const Duration(days: 2)), startHour: 16, hours: 3, maxPlayers: 12,
          level: 'All levels', pricePerHead: 100, courtId: 'c1', courtName: 'Court 1',
          joins: const [OpenPlayJoin('Kim Dela Cruz', 2, 200), OpenPlayJoin('Paolo Reyes', 1, 100)],
        ),
      ];
  @override
  Future<SummaryData> summary(DateTime from, DateTime to) async => SummaryData(
        from: from,
        to: to,
        rows: [
          for (var i = 0; i < 7; i++) SummaryRow(dateOnly(from).add(Duration(days: i)), 18, 2, 1000, 'c1', 'u1', 'Andrea Villanueva'),
          SummaryRow(dateOnly(to), 9, 1, 400, 'c2', 'u2', 'Kim Dela Cruz'),
          SummaryRow(dateOnly(to), 10, 1, 350, 'c2', 'guest:juan', 'Juan Dela Cruz'),
          SummaryRow(dateOnly(to), 14, 1, 450, 'c1', 'u3', 'Bea Mendoza'),
        ],
        openPlay: [(date: dateOnly(to), courtId: 'c1', heads: 3, amount: 300)],
      );
  @override
  Future<AdminBookingDetail?> booking(String id) async => AdminBookingDetail(
        id: id, code: 'EMB-1031-0042', date: today, startHour: 18, hours: 2, players: 4, paddles: 0,
        note: 'First time playing', courtTotal: 1000, paddleTotal: 0, total: 1000, amountPaid: 500,
        payOption: 'half', status: 'paid', payMethod: 'gcash', receiptNo: 'GC-8839102215', receiptUrl: 'r.jpg',
        receiptCheckedAt: null, balancePaidAt: null, lateNotice: false, paidAt: DateTime.now(), cancelledAt: null,
        cancelReason: null, checkedInAt: null, source: 'online', courtName: 'Court 1', userId: 'u',
        playerName: 'Miguel Santos', phone: '+63 917 555 0142', email: 'miguel.santos@gmail.com',
      );
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class FakeRepo implements EmberRepository {
  @override
  Future<Pricing> getPricing() async => Pricing.fallback;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class FakeAuthService implements AuthService {
  @override
  Stream<Never> authStateChanges() => const Stream.empty();
  @override
  String? get email => 'owner@emberpickleball.ph';
  @override
  bool get hasPassword => true;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

AdminViewModel seededAdmin() {
  final a = AdminViewModel(FakeAdminRepo(), FakeRepo())
    ..pricing = Pricing.fallback
    ..courts = const [
      Court(id: 'c1', number: 1, name: 'Court 1', description: ''),
      Court(id: 'c2', number: 2, name: 'Court 2', description: ''),
    ]
    ..today = sampleDay(today)
    ..schedule = sampleDay(today)
    ..active = [
      AdminBookingRow(id: 'c1-18', code: 'EMB-1104-0018', date: today, startHour: 18, hours: 2, total: 900, amountPaid: 450,
          status: 'paid', source: 'online', courtName: 'Court 1', playerName: 'Andrea Villanueva', receiptToCheck: true),
      AdminBookingRow(id: 'c2-21', code: 'EMB-1104-W001', date: today, startHour: 21, hours: 1, total: 500, amountPaid: 500,
          status: 'checked_in', source: 'walk_in', courtName: 'Court 2', playerName: 'Joshua Tan', receiptToCheck: false),
    ]
    ..refunds = [
      RefundRequest(id: 'r1', amount: 500, reason: 'Schedule changed', status: 'waiting', createdAt: DateTime.now(),
          userId: 'u', playerName: 'Miguel Santos', bookingId: 'b', code: 'EMB-1102-0061', courtName: 'Court 1',
          date: today.add(const Duration(days: 4)), startHour: 18, hours: 1, cancelledAt: DateTime.now(), openPlay: false),
      RefundRequest(id: 'r2', amount: 400, reason: 'x', status: 'refunded', createdAt: DateTime.now(), userId: 'u',
          playerName: 'Bea Mendoza', bookingId: 'b2', code: 'EMB-1020-0012', courtName: 'Court 2', date: today,
          startHour: 9, hours: 1, cancelledAt: DateTime.now().subtract(const Duration(days: 2)), openPlay: false),
    ]
    ..reports = [
      PlayerReport(id: 'abcd1234', category: 'court_condition', message: 'Court 2 light flickering after 7 PM',
          status: 'sent', createdAt: DateTime.now(), userId: 'u', playerName: 'Kim Dela Cruz', bookingCode: null, courtId: null),
      PlayerReport(id: 'ef561234', category: 'payment', message: 'GCash charged me twice for one booking',
          status: 'in_review', createdAt: DateTime.now(), userId: 'u', playerName: 'Miguel Santos',
          bookingCode: 'EMB-1021-0030', courtId: 'c1'),
    ]
    ..announcements = [LiveAnnouncement('a1', 'Rain delay today', 'Courts are wet.', 'all', DateTime.now())]
    ..playerCount = 42;
  return a;
}

Future<void> pumpAdmin(WidgetTester tester, Widget page, {required bool dark, AdminViewModel? admin}) async {
  final previous = FlutterError.onError;
  FlutterError.onError = (d) {
    // Print where a layout error happened (widget + file:line), then fail.
    debugPrint(d.toString());
    previous?.call(d);
  };
  addTearDown(() => FlutterError.onError = previous);
  tester.view.physicalSize = const Size(390, 844) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final theme = ThemeViewModel();
  if (dark) await theme.toggle();
  final auth = AuthViewModel(FakeAuthService(), FakeRepo())
    ..user = const AppUser(
      id: 'owner', name: 'Ember Owner', email: 'owner@emberpickleball.ph', phone: null, role: 'owner',
      privacyAcceptedAt: null, reminderHours: 1, gameReminders: true, courtUpdates: true,
    );
  await tester.pumpWidget(MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: admin ?? seededAdmin()),
      ChangeNotifierProvider.value(value: auth),
      ChangeNotifierProvider.value(value: theme),
      ChangeNotifierProvider(create: (_) => AdminLockViewModel()),
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: EmberTokens.theme(dark: dark),
      home: Builder(builder: (_) => page),
    ),
  ));
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  final screens = <String, Widget Function()>{
    'PIN login': () => AdminPinView(onCreatePin: () {}),
    'Create PIN': () => CreatePinView(onDone: () {}),
    'Dashboard': () => AdminShell(onChangePin: () {}),
    'Booking details': () => const AdminBookingDetailView(bookingId: 'b'),
    'Block time': () => const BlockTimeView(),
    'Prices': () => const PricesView(),
    'Refunds': () => const RefundsView(),
    'Reports': () => const ReportsView(),
    'Announce': () => const AnnounceView(),
    'Walk-in': () => const WalkInView(),
    'Open play': () => const OpenPlayView(),
    'Summary': () => const SummaryView(),
  };

  for (final dark in [false, true]) {
    for (final e in screens.entries) {
      testWidgets('${e.key} renders (${dark ? 'dark' : 'light'})', (tester) async {
        await pumpAdmin(tester, e.value(), dark: dark);
        expect(tester.takeException(), isNull);
      });
    }

    for (final tab in AdminTab.values) {
      testWidgets('Tab ${tab.name} renders (${dark ? 'dark' : 'light'})', (tester) async {
        final a = seededAdmin()..tab = tab;
        await pumpAdmin(tester, AdminShell(onChangePin: () {}), dark: dark, admin: a);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
