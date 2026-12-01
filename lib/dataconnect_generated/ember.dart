library ember_connector;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'admin_day.dart';

part 'admin_bookings.dart';

part 'admin_booking.dart';

part 'admin_refunds.dart';

part 'admin_reports.dart';

part 'admin_players.dart';

part 'admin_closed_hours.dart';

part 'admin_open_plays.dart';

part 'admin_announcements.dart';

part 'admin_summary.dart';

part 'admin_check_in.dart';

part 'admin_undo_check_in.dart';

part 'admin_mark_fully_paid.dart';

part 'admin_mark_pending.dart';

part 'admin_approve_payment.dart';

part 'admin_reject_payment.dart';

part 'admin_cancel_unpaid.dart';

part 'admin_no_show.dart';

part 'admin_cancel_and_refund.dart';

part 'admin_cancel_walk_in.dart';

part 'admin_decide_refund.dart';

part 'admin_set_report_status.dart';

part 'admin_walk_in1.dart';

part 'admin_walk_in2.dart';

part 'admin_walk_in3.dart';

part 'admin_queue_add.dart';

part 'admin_queue_set_status.dart';

part 'admin_block_hours.dart';

part 'admin_unblock_hours.dart';

part 'admin_save_prices.dart';

part 'admin_set_open_play_price.dart';

part 'admin_create_open_play.dart';

part 'admin_cancel_open_play.dart';

part 'admin_announce_all.dart';

part 'admin_announce_today.dart';

part 'admin_remove_announcement.dart';

part 'admin_receipt.dart';

part 'admin_report_photo.dart';

part 'admin_save_payment_accounts.dart';

part 'upsert_me.dart';

part 'accept_privacy.dart';

part 'update_profile.dart';

part 'update_notification_prefs.dart';

part 'hold_booking1.dart';

part 'hold_booking2.dart';

part 'hold_booking3.dart';

part 'update_hold.dart';

part 'submit_payment.dart';

part 'reschedule_booking1.dart';

part 'reschedule_booking2.dart';

part 'reschedule_booking3.dart';

part 'request_reschedule_refund.dart';

part 'set_late_notice.dart';

part 'send_report.dart';

part 'send_feedback.dart';

part 'join_open_play.dart';

part 'delete_my_account.dart';

part 'release_hold.dart';

part 'cancel_booking.dart';

part 'mark_all_notifications_read.dart';

part 'get_settings.dart';

part 'public_open_plays.dart';

part 'public_queue.dart';

part 'list_courts.dart';

part 'day_availability.dart';

part 'latest_announcement.dart';

part 'get_me.dart';

part 'my_bookings.dart';

part 'my_reports.dart';

part 'my_open_play_joins.dart';

part 'my_data.dart';

part 'my_notifications.dart';







class EmberConnector {
  
  
  AdminDayVariablesBuilder adminDay ({required DateTime date, }) {
    return AdminDayVariablesBuilder(dataConnect, date: date,);
  }
  
  
  AdminBookingsVariablesBuilder adminBookings ({required DateTime from, }) {
    return AdminBookingsVariablesBuilder(dataConnect, from: from,);
  }
  
  
  AdminBookingVariablesBuilder adminBooking ({required String id, }) {
    return AdminBookingVariablesBuilder(dataConnect, id: id,);
  }
  
  
  AdminRefundsVariablesBuilder adminRefunds () {
    return AdminRefundsVariablesBuilder(dataConnect, );
  }
  
  
  AdminReportsVariablesBuilder adminReports () {
    return AdminReportsVariablesBuilder(dataConnect, );
  }
  
  
  AdminPlayersVariablesBuilder adminPlayers () {
    return AdminPlayersVariablesBuilder(dataConnect, );
  }
  
  
  AdminClosedHoursVariablesBuilder adminClosedHours ({required DateTime from, }) {
    return AdminClosedHoursVariablesBuilder(dataConnect, from: from,);
  }
  
  
  AdminOpenPlaysVariablesBuilder adminOpenPlays ({required DateTime from, }) {
    return AdminOpenPlaysVariablesBuilder(dataConnect, from: from,);
  }
  
  
  AdminAnnouncementsVariablesBuilder adminAnnouncements () {
    return AdminAnnouncementsVariablesBuilder(dataConnect, );
  }
  
  
  AdminSummaryVariablesBuilder adminSummary ({required DateTime from, required DateTime to, }) {
    return AdminSummaryVariablesBuilder(dataConnect, from: from,to: to,);
  }
  
  
  AdminCheckInVariablesBuilder adminCheckIn ({required String id, }) {
    return AdminCheckInVariablesBuilder(dataConnect, id: id,);
  }
  
  
  AdminUndoCheckInVariablesBuilder adminUndoCheckIn ({required String id, }) {
    return AdminUndoCheckInVariablesBuilder(dataConnect, id: id,);
  }
  
  
  AdminMarkFullyPaidVariablesBuilder adminMarkFullyPaid ({required String id, required int total, }) {
    return AdminMarkFullyPaidVariablesBuilder(dataConnect, id: id,total: total,);
  }
  
  
  AdminMarkPendingVariablesBuilder adminMarkPending ({required String id, required int amountPaid, }) {
    return AdminMarkPendingVariablesBuilder(dataConnect, id: id,amountPaid: amountPaid,);
  }
  
  
  AdminApprovePaymentVariablesBuilder adminApprovePayment ({required String id, required String userId, required String title, required String body, }) {
    return AdminApprovePaymentVariablesBuilder(dataConnect, id: id,userId: userId,title: title,body: body,);
  }
  
  
  AdminRejectPaymentVariablesBuilder adminRejectPayment ({required String id, required String userId, required String reason, required String title, required String body, }) {
    return AdminRejectPaymentVariablesBuilder(dataConnect, id: id,userId: userId,reason: reason,title: title,body: body,);
  }
  
  
  AdminCancelUnpaidVariablesBuilder adminCancelUnpaid ({required String id, required String userId, required String reason, required String title, required String body, }) {
    return AdminCancelUnpaidVariablesBuilder(dataConnect, id: id,userId: userId,reason: reason,title: title,body: body,);
  }
  
  
  AdminNoShowVariablesBuilder adminNoShow ({required String id, required String userId, required String title, required String body, }) {
    return AdminNoShowVariablesBuilder(dataConnect, id: id,userId: userId,title: title,body: body,);
  }
  
  
  AdminCancelAndRefundVariablesBuilder adminCancelAndRefund ({required String id, required String userId, required int amount, required String reason, required String title, required String body, }) {
    return AdminCancelAndRefundVariablesBuilder(dataConnect, id: id,userId: userId,amount: amount,reason: reason,title: title,body: body,);
  }
  
  
  AdminCancelWalkInVariablesBuilder adminCancelWalkIn ({required String id, required String reason, }) {
    return AdminCancelWalkInVariablesBuilder(dataConnect, id: id,reason: reason,);
  }
  
  
  AdminDecideRefundVariablesBuilder adminDecideRefund ({required String id, required String bookingId, required String userId, required String status, required String bookingStatus, required String title, required String body, }) {
    return AdminDecideRefundVariablesBuilder(dataConnect, id: id,bookingId: bookingId,userId: userId,status: status,bookingStatus: bookingStatus,title: title,body: body,);
  }
  
  
  AdminSetReportStatusVariablesBuilder adminSetReportStatus ({required String id, required String userId, required String status, required String title, required String body, }) {
    return AdminSetReportStatusVariablesBuilder(dataConnect, id: id,userId: userId,status: status,title: title,body: body,);
  }
  
  
  AdminWalkIn1VariablesBuilder adminWalkIn1 ({required String code, required String courtId, required DateTime date, required int h1, required String name, required String payMethod, required int total, }) {
    return AdminWalkIn1VariablesBuilder(dataConnect, code: code,courtId: courtId,date: date,h1: h1,name: name,payMethod: payMethod,total: total,);
  }
  
  
  AdminWalkIn2VariablesBuilder adminWalkIn2 ({required String code, required String courtId, required DateTime date, required int h1, required int h2, required String name, required String payMethod, required int total, }) {
    return AdminWalkIn2VariablesBuilder(dataConnect, code: code,courtId: courtId,date: date,h1: h1,h2: h2,name: name,payMethod: payMethod,total: total,);
  }
  
  
  AdminWalkIn3VariablesBuilder adminWalkIn3 ({required String code, required String courtId, required DateTime date, required int h1, required int h2, required int h3, required String name, required String payMethod, required int total, }) {
    return AdminWalkIn3VariablesBuilder(dataConnect, code: code,courtId: courtId,date: date,h1: h1,h2: h2,h3: h3,name: name,payMethod: payMethod,total: total,);
  }
  
  
  AdminQueueAddVariablesBuilder adminQueueAdd ({required String name, required int hours, required DateTime date, }) {
    return AdminQueueAddVariablesBuilder(dataConnect, name: name,hours: hours,date: date,);
  }
  
  
  AdminQueueSetStatusVariablesBuilder adminQueueSetStatus ({required String id, required String status, }) {
    return AdminQueueSetStatusVariablesBuilder(dataConnect, id: id,status: status,);
  }
  
  
  AdminBlockHoursVariablesBuilder adminBlockHours ({required String courtId, required DateTime date, required List<int> hours, required String reason, }) {
    return AdminBlockHoursVariablesBuilder(dataConnect, courtId: courtId,date: date,hours: hours,reason: reason,);
  }
  
  
  AdminUnblockHoursVariablesBuilder adminUnblockHours ({required List<String> ids, }) {
    return AdminUnblockHoursVariablesBuilder(dataConnect, ids: ids,);
  }
  
  
  AdminSavePricesVariablesBuilder adminSavePrices ({required int rateMorning, required int rateMidday, required int rateAfternoon, required int rateEvening, }) {
    return AdminSavePricesVariablesBuilder(dataConnect, rateMorning: rateMorning,rateMidday: rateMidday,rateAfternoon: rateAfternoon,rateEvening: rateEvening,);
  }
  
  
  AdminSetOpenPlayPriceVariablesBuilder adminSetOpenPlayPrice ({required int price, }) {
    return AdminSetOpenPlayPriceVariablesBuilder(dataConnect, price: price,);
  }
  
  
  AdminCreateOpenPlayVariablesBuilder adminCreateOpenPlay ({required String courtId, required DateTime date, required int startHour, required int hours, required int maxPlayers, required String level, required int price, }) {
    return AdminCreateOpenPlayVariablesBuilder(dataConnect, courtId: courtId,date: date,startHour: startHour,hours: hours,maxPlayers: maxPlayers,level: level,price: price,);
  }
  
  
  AdminCancelOpenPlayVariablesBuilder adminCancelOpenPlay ({required String id, }) {
    return AdminCancelOpenPlayVariablesBuilder(dataConnect, id: id,);
  }
  
  
  AdminAnnounceAllVariablesBuilder adminAnnounceAll ({required String title, required String message, }) {
    return AdminAnnounceAllVariablesBuilder(dataConnect, title: title,message: message,);
  }
  
  
  AdminAnnounceTodayVariablesBuilder adminAnnounceToday ({required String title, required String message, required DateTime date, }) {
    return AdminAnnounceTodayVariablesBuilder(dataConnect, title: title,message: message,date: date,);
  }
  
  
  AdminRemoveAnnouncementVariablesBuilder adminRemoveAnnouncement ({required String id, }) {
    return AdminRemoveAnnouncementVariablesBuilder(dataConnect, id: id,);
  }
  
  
  AdminReceiptVariablesBuilder adminReceipt ({required String bookingId, }) {
    return AdminReceiptVariablesBuilder(dataConnect, bookingId: bookingId,);
  }
  
  
  AdminReportPhotoVariablesBuilder adminReportPhoto ({required String id, }) {
    return AdminReportPhotoVariablesBuilder(dataConnect, id: id,);
  }
  
  
  AdminSavePaymentAccountsVariablesBuilder adminSavePaymentAccounts () {
    return AdminSavePaymentAccountsVariablesBuilder(dataConnect, );
  }
  
  
  UpsertMeVariablesBuilder upsertMe ({required String name, required String email, }) {
    return UpsertMeVariablesBuilder(dataConnect, name: name,email: email,);
  }
  
  
  AcceptPrivacyVariablesBuilder acceptPrivacy () {
    return AcceptPrivacyVariablesBuilder(dataConnect, );
  }
  
  
  UpdateProfileVariablesBuilder updateProfile ({required String name, }) {
    return UpdateProfileVariablesBuilder(dataConnect, name: name,);
  }
  
  
  UpdateNotificationPrefsVariablesBuilder updateNotificationPrefs ({required int reminderHours, required bool gameReminders, required bool courtUpdates, }) {
    return UpdateNotificationPrefsVariablesBuilder(dataConnect, reminderHours: reminderHours,gameReminders: gameReminders,courtUpdates: courtUpdates,);
  }
  
  
  HoldBooking1VariablesBuilder holdBooking1 ({required String code, required String courtId, required DateTime date, required int h1, required int players, required int paddles, required int courtTotal, required int paddleTotal, required int total, }) {
    return HoldBooking1VariablesBuilder(dataConnect, code: code,courtId: courtId,date: date,h1: h1,players: players,paddles: paddles,courtTotal: courtTotal,paddleTotal: paddleTotal,total: total,);
  }
  
  
  HoldBooking2VariablesBuilder holdBooking2 ({required String code, required String courtId, required DateTime date, required int h1, required int h2, required int players, required int paddles, required int courtTotal, required int paddleTotal, required int total, }) {
    return HoldBooking2VariablesBuilder(dataConnect, code: code,courtId: courtId,date: date,h1: h1,h2: h2,players: players,paddles: paddles,courtTotal: courtTotal,paddleTotal: paddleTotal,total: total,);
  }
  
  
  HoldBooking3VariablesBuilder holdBooking3 ({required String code, required String courtId, required DateTime date, required int h1, required int h2, required int h3, required int players, required int paddles, required int courtTotal, required int paddleTotal, required int total, }) {
    return HoldBooking3VariablesBuilder(dataConnect, code: code,courtId: courtId,date: date,h1: h1,h2: h2,h3: h3,players: players,paddles: paddles,courtTotal: courtTotal,paddleTotal: paddleTotal,total: total,);
  }
  
  
  UpdateHoldVariablesBuilder updateHold ({required String id, required int players, required int paddles, required int paddleTotal, required int total, }) {
    return UpdateHoldVariablesBuilder(dataConnect, id: id,players: players,paddles: paddles,paddleTotal: paddleTotal,total: total,);
  }
  
  
  SubmitPaymentVariablesBuilder submitPayment ({required String id, required String payMethod, required String payOption, required int amountPaid, required String image, required String title, required String body, }) {
    return SubmitPaymentVariablesBuilder(dataConnect, id: id,payMethod: payMethod,payOption: payOption,amountPaid: amountPaid,image: image,title: title,body: body,);
  }
  
  
  RescheduleBooking1VariablesBuilder rescheduleBooking1 ({required String id, required String courtId, required DateTime date, required int h1, required int courtTotal, required int total, }) {
    return RescheduleBooking1VariablesBuilder(dataConnect, id: id,courtId: courtId,date: date,h1: h1,courtTotal: courtTotal,total: total,);
  }
  
  
  RescheduleBooking2VariablesBuilder rescheduleBooking2 ({required String id, required String courtId, required DateTime date, required int h1, required int h2, required int courtTotal, required int total, }) {
    return RescheduleBooking2VariablesBuilder(dataConnect, id: id,courtId: courtId,date: date,h1: h1,h2: h2,courtTotal: courtTotal,total: total,);
  }
  
  
  RescheduleBooking3VariablesBuilder rescheduleBooking3 ({required String id, required String courtId, required DateTime date, required int h1, required int h2, required int h3, required int courtTotal, required int total, }) {
    return RescheduleBooking3VariablesBuilder(dataConnect, id: id,courtId: courtId,date: date,h1: h1,h2: h2,h3: h3,courtTotal: courtTotal,total: total,);
  }
  
  
  RequestRescheduleRefundVariablesBuilder requestRescheduleRefund ({required String bookingId, required int amount, }) {
    return RequestRescheduleRefundVariablesBuilder(dataConnect, bookingId: bookingId,amount: amount,);
  }
  
  
  SetLateNoticeVariablesBuilder setLateNotice ({required String id, required bool late, }) {
    return SetLateNoticeVariablesBuilder(dataConnect, id: id,late: late,);
  }
  
  
  SendReportVariablesBuilder sendReport ({required String category, required String message, }) {
    return SendReportVariablesBuilder(dataConnect, category: category,message: message,);
  }
  
  
  SendFeedbackVariablesBuilder sendFeedback ({required int rating, }) {
    return SendFeedbackVariablesBuilder(dataConnect, rating: rating,);
  }
  
  
  JoinOpenPlayVariablesBuilder joinOpenPlay ({required String openPlayId, required int heads, required int amount, required String payMethod, required String image, }) {
    return JoinOpenPlayVariablesBuilder(dataConnect, openPlayId: openPlayId,heads: heads,amount: amount,payMethod: payMethod,image: image,);
  }
  
  
  DeleteMyAccountVariablesBuilder deleteMyAccount () {
    return DeleteMyAccountVariablesBuilder(dataConnect, );
  }
  
  
  ReleaseHoldVariablesBuilder releaseHold ({required String id, }) {
    return ReleaseHoldVariablesBuilder(dataConnect, id: id,);
  }
  
  
  CancelBookingVariablesBuilder cancelBooking ({required String id, required String reason, required int refundAmount, required String refundStatus, }) {
    return CancelBookingVariablesBuilder(dataConnect, id: id,reason: reason,refundAmount: refundAmount,refundStatus: refundStatus,);
  }
  
  
  MarkAllNotificationsReadVariablesBuilder markAllNotificationsRead () {
    return MarkAllNotificationsReadVariablesBuilder(dataConnect, );
  }
  
  
  GetSettingsVariablesBuilder getSettings () {
    return GetSettingsVariablesBuilder(dataConnect, );
  }
  
  
  PublicOpenPlaysVariablesBuilder publicOpenPlays ({required DateTime from, }) {
    return PublicOpenPlaysVariablesBuilder(dataConnect, from: from,);
  }
  
  
  PublicQueueVariablesBuilder publicQueue ({required DateTime date, }) {
    return PublicQueueVariablesBuilder(dataConnect, date: date,);
  }
  
  
  ListCourtsVariablesBuilder listCourts () {
    return ListCourtsVariablesBuilder(dataConnect, );
  }
  
  
  DayAvailabilityVariablesBuilder dayAvailability ({required DateTime date, }) {
    return DayAvailabilityVariablesBuilder(dataConnect, date: date,);
  }
  
  
  LatestAnnouncementVariablesBuilder latestAnnouncement () {
    return LatestAnnouncementVariablesBuilder(dataConnect, );
  }
  
  
  GetMeVariablesBuilder getMe () {
    return GetMeVariablesBuilder(dataConnect, );
  }
  
  
  MyBookingsVariablesBuilder myBookings () {
    return MyBookingsVariablesBuilder(dataConnect, );
  }
  
  
  MyReportsVariablesBuilder myReports () {
    return MyReportsVariablesBuilder(dataConnect, );
  }
  
  
  MyOpenPlayJoinsVariablesBuilder myOpenPlayJoins () {
    return MyOpenPlayJoinsVariablesBuilder(dataConnect, );
  }
  
  
  MyDataVariablesBuilder myData () {
    return MyDataVariablesBuilder(dataConnect, );
  }
  
  
  MyNotificationsVariablesBuilder myNotifications () {
    return MyNotificationsVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'asia-southeast1',
    'ember',
    'emberapp',
  );

  EmberConnector({required this.dataConnect});
  static EmberConnector get instance {
    
    return EmberConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
