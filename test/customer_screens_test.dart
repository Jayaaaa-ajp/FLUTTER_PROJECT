// Renders every customer screen at the design's phone size (390 × 844) in
// light and dark mode with sample data. Fails on layout overflow or build errors.
import 'package:ember_app/view_models/admin_lock_view_model.dart';
import 'package:ember_app/view_models/auth_view_model.dart';
import 'package:ember_app/view_models/booking_flow_view_model.dart';
import 'package:ember_app/view_models/bookings_view_model.dart';
import 'package:ember_app/view_models/catalog_view_model.dart';
import 'package:ember_app/view_models/help_view_model.dart';
import 'package:ember_app/view_models/notifications_view_model.dart';
import 'package:ember_app/view_models/shell_view_model.dart';
import 'package:ember_app/view_models/theme_view_model.dart';
import 'package:ember_app/core/ember_tokens.dart';
import 'package:ember_app/core/formatters.dart';
import 'package:ember_app/models/app_user.dart';
import 'package:ember_app/models/availability.dart';
import 'package:ember_app/models/booking.dart';
import 'package:ember_app/models/booking_draft.dart';
import 'package:ember_app/models/court.dart';
import 'package:ember_app/models/player.dart';
import 'package:ember_app/models/pricing.dart';
import 'package:ember_app/data/services/auth_service.dart';
import 'package:ember_app/data/repositories/ember_repository.dart';
import 'package:ember_app/views/auth/consent_view.dart';
import 'package:ember_app/views/auth/login_view.dart';
import 'package:ember_app/views/auth/signup_view.dart';
import 'package:ember_app/views/auth/welcome_view.dart';
import 'package:ember_app/views/booking/court_details_view.dart';
import 'package:ember_app/views/booking/payment_view.dart';
import 'package:ember_app/views/booking/processing_view.dart';
import 'package:ember_app/views/booking/review_view.dart';
import 'package:ember_app/views/booking/select_slot_view.dart';
import 'package:ember_app/views/bookings/booking_details_view.dart';
import 'package:ember_app/views/bookings/cancel_view.dart';
import 'package:ember_app/views/bookings/reschedule_view.dart';
import 'package:ember_app/views/help/my_reports_view.dart';
import 'package:ember_app/views/help/open_play_view.dart';
import 'package:ember_app/views/help/report_problem_view.dart';
import 'package:ember_app/views/help/send_feedback_view.dart';
import 'package:ember_app/views/home/shell_view.dart';
import 'package:ember_app/views/profile/delete_account_view.dart';
import 'package:ember_app/views/profile/edit_profile_view.dart';
import 'package:ember_app/views/profile/notifications_view.dart';
import 'package:ember_app/views/profile/privacy_data_view.dart';
import 'package:ember_app/views/profile/settings_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());
const courts = [
  Court(id: 'c1', number: 1, name: 'Court 1', description: 'Covered court with LED lights.'),
  Court(id: 'c2', number: 2, name: 'Court 2', description: 'Open-air court beside the lounge.'),
];

Booking booking(String id, {int days = 3, int start = 18, int hours = 2, String status = 'paid', int? paid, bool late = false}) => Booking(
      id: id,
      code: 'EMB-1104-00$start',
      courtId: 'c1',
      courtName: 'Court 1',
      date: today.add(Duration(days: days)),
      startHour: start,
      hours: hours,
      players: 4,
      paddles: 2,
      note: 'First time playing',
      courtTotal: 1000,
      paddleTotal: 160,
      total: 1160,
      status: status,
      payMethod: 'gcash',
      payOption: paid == null ? 'full' : 'half',
      amountPaid: paid,
      receiptNo: null,
      paidAt: DateTime.now(),
      lateNotice: late,
      rescheduleCount: 0,
      cancelledAt: null,
    );

final sampleBookings = [
  booking('b1', paid: 580),
  booking('b2', days: 0, start: 23 - 1, hours: 1, late: true),
  booking('b3', days: -3, status: 'cancelled'),
];

class FakeRepo implements EmberRepository {
  @override
  PaymentAccounts get accounts => const PaymentAccounts(accountName: 'Ember Pickleball', gcashNumber: '0917 123 4567');
  @override
  Future<Pricing> getPricing() async => Pricing.fallback;
  @override
  Future<List<Court>> listCourts() async => courts;
  @override
  Future<DayAvailability> dayAvailability(DateTime date) async => DayAvailability(
        date: dateOnly(date),
        locked: [LockedHour(courtId: 'c1', hour: 19, status: 'paid', holdExpiresAt: DateTime(2000))],
        blocked: const [BlockedSlot('c1', 12, 'maintenance')],
      );
  @override
  Future<Announcement?> latestAnnouncement() async => Announcement('Rain delay', 'Court 2 opens at 9 AM.', DateTime.now());
  @override
  Future<List<Booking>> myBookings() async => sampleBookings;
  @override
  Future<List<AppNotification>> myNotifications() async => [
        AppNotification(id: 'n1', kind: 'payment', title: 'Down payment received', body: '₱580 (50%) via GCash.', read: false, createdAt: DateTime.now()),
        AppNotification(id: 'n2', kind: 'reminder', title: 'Game in 3 hours', body: 'Court 1 at 6 PM.', read: true, createdAt: DateTime.now()),
      ];
  @override
  Future<List<MyReport>> myReports() async => [
        MyReport('abcd-1234', 'payment', 'GCash charged me twice', 'in_review', DateTime.now(), 'EMB-1104-0018'),
        MyReport('efgh-5678', 'court_condition', 'Net on Court 2 is loose', 'fixed', DateTime.now(), null),
      ];
  @override
  Future<List<OpenPlaySlot>> openPlays() async => [
        OpenPlaySlot(id: 'o1', date: today.add(const Duration(days: 2)), startHour: 16, hours: 3, maxPlayers: 12, level: 'All levels',
            pricePerHead: 100, courtName: 'Court 1', joined: 7),
        OpenPlaySlot(id: 'o2', date: today.add(const Duration(days: 5)), startHour: 8, hours: 2, maxPlayers: 8, level: 'Beginners',
            pricePerHead: 100, courtName: 'Court 2', joined: 8),
      ];
  @override
  Future<List<MyOpenPlayJoin>> myOpenPlayJoins() async =>
      [MyOpenPlayJoin('j1', 2, 200, today.add(const Duration(days: 2)), 16, 3, 'Court 1', 'scheduled')];
  @override
  Future<List<QueueSpot>> queue() async => [QueueSpot('q1', 'Ana Reyes', 1, DateTime.now()), QueueSpot('q2', 'Ben Cruz', 2, DateTime.now())];
  @override
  Future<void> holdBooking(BookingDraft d, Pricing p) async {
    d
      ..bookingId = 'held'
      ..code = 'EMB-1104-0042'
      ..holdExpiresAt = DateTime.now().add(const Duration(minutes: 10));
  }

  @override
  Future<void> submitPayment(BookingDraft d, Pricing p, {required String method, required bool full, required String receiptBase64}) async {}
  @override
  Future<void> releaseHold(String bookingId) async {}
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class FakeAuthService implements AuthService {
  @override
  Stream<Never> authStateChanges() => const Stream.empty();
  @override
  String? get email => 'andrea@gmail.com';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

Future<BookingFlowViewModel> heldFlow(EmberRepository repo, {bool receipt = false}) async {
  final f = BookingFlowViewModel(repo: repo, pricing: Pricing.fallback, courts: courts, court: courts.first);
  f.selectStart(17, withHours: 2);
  await f.holdSlot();
  if (receipt) f.setReceipt('aGVsbG8=', 'gcash_receipt.jpg');
  return f;
}

Future<void> pumpPage(WidgetTester tester, Widget Function() page, {required bool dark, ShellTab tab = ShellTab.home, BookingFlowViewModel? flow}) async {
  final previous = FlutterError.onError;
  FlutterError.onError = (d) {
    debugPrint(d.toString());
    previous?.call(d);
  };
  addTearDown(() => FlutterError.onError = previous);
  tester.view.physicalSize = const Size(390, 844) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final repo = FakeRepo();
  final theme = ThemeViewModel();
  if (dark) await theme.toggle();
  final auth = AuthViewModel(FakeAuthService(), repo)
    ..user = const AppUser(
      id: 'u1', name: 'Andrea Villanueva', email: 'andrea@gmail.com', phone: '0917 555 0142', role: 'player',
      privacyAcceptedAt: null, reminderHours: 3, gameReminders: true, courtUpdates: true,
    );
  final catalog = CatalogViewModel(repo);
  final bookings = BookingsViewModel(repo);
  final notes = NotificationsViewModel(repo);
  final help = HelpViewModel(repo);
  await tester.runAsync(() async {
    await catalog.load();
    await bookings.load();
    await notes.load();
    await help.loadQueue();
  });
  final w = page();
  await tester.pumpWidget(MultiProvider(
    providers: [
      Provider<EmberRepository>.value(value: repo),
      ChangeNotifierProvider.value(value: auth),
      ChangeNotifierProvider.value(value: theme),
      ChangeNotifierProvider(create: (_) => AdminLockViewModel()),
      ChangeNotifierProvider(create: (_) => ShellViewModel()..go(tab)),
      ChangeNotifierProvider.value(value: catalog),
      ChangeNotifierProvider.value(value: bookings),
      ChangeNotifierProvider.value(value: notes),
      ChangeNotifierProvider.value(value: help),
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: EmberTokens.theme(dark: dark),
      home: flow == null ? w : ChangeNotifierProvider.value(value: flow, child: w),
    ),
  ));
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pump(const Duration(milliseconds: 600));
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => SharedPreferences.setMockInitialValues({'onboarding_seen': true}));

  final b1 = sampleBookings.first;
  final screens = <String, Widget Function()>{
    'Welcome': () => const WelcomeView(),
    'Login': () => const LoginView(),
    'Sign up': () => const SignUpView(),
    'Consent': () => const ConsentView(),
    'Reminders prompt': () => const NotifPermissionView(),
    'Court details': () => CourtDetailsView(initialCourt: courts.first),
    'Booking details': () => BookingDetailsView(bookingId: b1.id),
    'Booking details (today, late)': () => const BookingDetailsView(bookingId: 'b2'),
    'Reschedule': () => RescheduleView(booking: b1),
    'Cancel': () => CancelView(booking: b1),
    'Notifications': () => const NotificationsView(),
    'Edit profile': () => const EditProfileView(),
    'Settings': () => const SettingsView(),
    'Privacy': () => const PrivacyDataView(),
    'Delete account': () => const DeleteAccountView(),
    'Report a problem': () => const ReportProblemView(category: 'payment'),
    'My reports': () => const MyReportsView(),
    'Send feedback': () => const SendFeedbackView(),
    'Open play': () => const OpenPlayView(),
  };

  for (final dark in [false, true]) {
    final mode = dark ? 'dark' : 'light';
    for (final e in screens.entries) {
      testWidgets('${e.key} renders ($mode)', (tester) async {
        await pumpPage(tester, e.value, dark: dark);
        expect(tester.takeException(), isNull);
      });
    }

    for (final tab in ShellTab.values) {
      testWidgets('Tab ${tab.name} renders ($mode)', (tester) async {
        await pumpPage(tester, () => const ShellView(), dark: dark, tab: tab);
        expect(tester.takeException(), isNull);
      });
    }

    final flowScreens = <String, (Widget Function(), bool)>{
      'Pick time': (() => const SelectSlotView(), false),
      'Review': (() => const ReviewView(), false),
      'Payment (no receipt)': (() => const PaymentView(), false),
      'Payment (receipt added)': (() => const PaymentView(), true),
      'Confirmed': (() => const BookingConfirmedView(), true),
      'Payment failed': (() => const PaymentFailedView(), true),
    };
    for (final e in flowScreens.entries) {
      testWidgets('${e.key} renders ($mode)', (tester) async {
        final flow = (await tester.runAsync(() => heldFlow(FakeRepo(), receipt: e.value.$2)))!;
        await pumpPage(tester, e.value.$1, dark: dark, flow: flow);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        flow.dispose();
      });
    }
  }
}
