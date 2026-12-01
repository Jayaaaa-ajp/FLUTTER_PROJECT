part of 'ember.dart';

class MyBookingsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  MyBookingsVariablesBuilder(this._dataConnect, );
  Deserializer<MyBookingsData> dataDeserializer = (dynamic json)  => MyBookingsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<MyBookingsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<MyBookingsData, void> ref() {
    
    return _dataConnect.query("MyBookings", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class MyBookingsBookings {
  final String id;
  final String code;
  final DateTime date;
  final int startHour;
  final int hours;
  final int players;
  final int paddles;
  final String? note;
  final int courtTotal;
  final int paddleTotal;
  final int total;
  final String status;
  final String? payMethod;
  final String payOption;
  final int amountPaid;
  final String? receiptNo;
  final Timestamp? paidAt;
  final bool lateNotice;
  final Timestamp? checkedInAt;
  final int rescheduleCount;
  final Timestamp? cancelledAt;
  final String? cancelReason;
  final String? receiptUrl;
  final Timestamp? receiptCheckedAt;
  final Timestamp createdAt;
  final MyBookingsBookingsCourt court;
  final List<MyBookingsBookingsRefundsOnBooking> refunds_on_booking;
  MyBookingsBookings.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  code = nativeFromJson<String>(json['code']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  players = nativeFromJson<int>(json['players']),
  paddles = nativeFromJson<int>(json['paddles']),
  note = json['note'] == null ? null : nativeFromJson<String>(json['note']),
  courtTotal = nativeFromJson<int>(json['courtTotal']),
  paddleTotal = nativeFromJson<int>(json['paddleTotal']),
  total = nativeFromJson<int>(json['total']),
  status = nativeFromJson<String>(json['status']),
  payMethod = json['payMethod'] == null ? null : nativeFromJson<String>(json['payMethod']),
  payOption = nativeFromJson<String>(json['payOption']),
  amountPaid = nativeFromJson<int>(json['amountPaid']),
  receiptNo = json['receiptNo'] == null ? null : nativeFromJson<String>(json['receiptNo']),
  paidAt = json['paidAt'] == null ? null : Timestamp.fromJson(json['paidAt']),
  lateNotice = nativeFromJson<bool>(json['lateNotice']),
  checkedInAt = json['checkedInAt'] == null ? null : Timestamp.fromJson(json['checkedInAt']),
  rescheduleCount = nativeFromJson<int>(json['rescheduleCount']),
  cancelledAt = json['cancelledAt'] == null ? null : Timestamp.fromJson(json['cancelledAt']),
  cancelReason = json['cancelReason'] == null ? null : nativeFromJson<String>(json['cancelReason']),
  receiptUrl = json['receiptUrl'] == null ? null : nativeFromJson<String>(json['receiptUrl']),
  receiptCheckedAt = json['receiptCheckedAt'] == null ? null : Timestamp.fromJson(json['receiptCheckedAt']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  court = MyBookingsBookingsCourt.fromJson(json['court']),
  refunds_on_booking = (json['refunds_on_booking'] as List<dynamic>)
        .map((e) => MyBookingsBookingsRefundsOnBooking.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyBookingsBookings otherTyped = other as MyBookingsBookings;
    return id == otherTyped.id && 
    code == otherTyped.code && 
    date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    players == otherTyped.players && 
    paddles == otherTyped.paddles && 
    note == otherTyped.note && 
    courtTotal == otherTyped.courtTotal && 
    paddleTotal == otherTyped.paddleTotal && 
    total == otherTyped.total && 
    status == otherTyped.status && 
    payMethod == otherTyped.payMethod && 
    payOption == otherTyped.payOption && 
    amountPaid == otherTyped.amountPaid && 
    receiptNo == otherTyped.receiptNo && 
    paidAt == otherTyped.paidAt && 
    lateNotice == otherTyped.lateNotice && 
    checkedInAt == otherTyped.checkedInAt && 
    rescheduleCount == otherTyped.rescheduleCount && 
    cancelledAt == otherTyped.cancelledAt && 
    cancelReason == otherTyped.cancelReason && 
    receiptUrl == otherTyped.receiptUrl && 
    receiptCheckedAt == otherTyped.receiptCheckedAt && 
    createdAt == otherTyped.createdAt && 
    court == otherTyped.court && 
    refunds_on_booking == otherTyped.refunds_on_booking;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, code.hashCode, date.hashCode, startHour.hashCode, hours.hashCode, players.hashCode, paddles.hashCode, note.hashCode, courtTotal.hashCode, paddleTotal.hashCode, total.hashCode, status.hashCode, payMethod.hashCode, payOption.hashCode, amountPaid.hashCode, receiptNo.hashCode, paidAt.hashCode, lateNotice.hashCode, checkedInAt.hashCode, rescheduleCount.hashCode, cancelledAt.hashCode, cancelReason.hashCode, receiptUrl.hashCode, receiptCheckedAt.hashCode, createdAt.hashCode, court.hashCode, refunds_on_booking.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['code'] = nativeToJson<String>(code);
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['players'] = nativeToJson<int>(players);
    json['paddles'] = nativeToJson<int>(paddles);
    if (note != null) {
      json['note'] = nativeToJson<String?>(note);
    }
    json['courtTotal'] = nativeToJson<int>(courtTotal);
    json['paddleTotal'] = nativeToJson<int>(paddleTotal);
    json['total'] = nativeToJson<int>(total);
    json['status'] = nativeToJson<String>(status);
    if (payMethod != null) {
      json['payMethod'] = nativeToJson<String?>(payMethod);
    }
    json['payOption'] = nativeToJson<String>(payOption);
    json['amountPaid'] = nativeToJson<int>(amountPaid);
    if (receiptNo != null) {
      json['receiptNo'] = nativeToJson<String?>(receiptNo);
    }
    if (paidAt != null) {
      json['paidAt'] = paidAt!.toJson();
    }
    json['lateNotice'] = nativeToJson<bool>(lateNotice);
    if (checkedInAt != null) {
      json['checkedInAt'] = checkedInAt!.toJson();
    }
    json['rescheduleCount'] = nativeToJson<int>(rescheduleCount);
    if (cancelledAt != null) {
      json['cancelledAt'] = cancelledAt!.toJson();
    }
    if (cancelReason != null) {
      json['cancelReason'] = nativeToJson<String?>(cancelReason);
    }
    if (receiptUrl != null) {
      json['receiptUrl'] = nativeToJson<String?>(receiptUrl);
    }
    if (receiptCheckedAt != null) {
      json['receiptCheckedAt'] = receiptCheckedAt!.toJson();
    }
    json['createdAt'] = createdAt.toJson();
    json['court'] = court.toJson();
    json['refunds_on_booking'] = refunds_on_booking.map((e) => e.toJson()).toList();
    return json;
  }

  MyBookingsBookings({
    required this.id,
    required this.code,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.players,
    required this.paddles,
    this.note,
    required this.courtTotal,
    required this.paddleTotal,
    required this.total,
    required this.status,
    this.payMethod,
    required this.payOption,
    required this.amountPaid,
    this.receiptNo,
    this.paidAt,
    required this.lateNotice,
    this.checkedInAt,
    required this.rescheduleCount,
    this.cancelledAt,
    this.cancelReason,
    this.receiptUrl,
    this.receiptCheckedAt,
    required this.createdAt,
    required this.court,
    required this.refunds_on_booking,
  });
}

@immutable
class MyBookingsBookingsCourt {
  final String id;
  final int number;
  final String name;
  MyBookingsBookingsCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  number = nativeFromJson<int>(json['number']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyBookingsBookingsCourt otherTyped = other as MyBookingsBookingsCourt;
    return id == otherTyped.id && 
    number == otherTyped.number && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, number.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['number'] = nativeToJson<int>(number);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  MyBookingsBookingsCourt({
    required this.id,
    required this.number,
    required this.name,
  });
}

@immutable
class MyBookingsBookingsRefundsOnBooking {
  final int amount;
  final String status;
  MyBookingsBookingsRefundsOnBooking.fromJson(dynamic json):
  
  amount = nativeFromJson<int>(json['amount']),
  status = nativeFromJson<String>(json['status']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyBookingsBookingsRefundsOnBooking otherTyped = other as MyBookingsBookingsRefundsOnBooking;
    return amount == otherTyped.amount && 
    status == otherTyped.status;
    
  }
  @override
  int get hashCode => Object.hashAll([amount.hashCode, status.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['amount'] = nativeToJson<int>(amount);
    json['status'] = nativeToJson<String>(status);
    return json;
  }

  MyBookingsBookingsRefundsOnBooking({
    required this.amount,
    required this.status,
  });
}

@immutable
class MyBookingsData {
  final List<MyBookingsBookings> bookings;
  MyBookingsData.fromJson(dynamic json):
  
  bookings = (json['bookings'] as List<dynamic>)
        .map((e) => MyBookingsBookings.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyBookingsData otherTyped = other as MyBookingsData;
    return bookings == otherTyped.bookings;
    
  }
  @override
  int get hashCode => bookings.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookings'] = bookings.map((e) => e.toJson()).toList();
    return json;
  }

  MyBookingsData({
    required this.bookings,
  });
}

