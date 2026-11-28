// import 'package:home_services/app/models/address_model.dart';
// import 'package:home_services/app/models/parents/model.dart';
// class OrderRequest extends Model {
//   String coupon_code;
//   Address address;
//   String note;
//   List<dynamic> service;
//
//   OrderRequest(String coupon_code, String note, Address address, List<dynamic> service) {
//     this.coupon_code = coupon_code;
//     this.note = note;
//     this.address = address;
//     this.service = service;
//   }
//   @override
//   Map<String, dynamic> toJson() {
//     var map = new Map<String, dynamic>();
//     map["coupon_code"] = coupon_code;
//     map["note"] = note;
//     map['address'] = address;
//     map["service"] = service;
//
//     return map;
//   }
// }


import 'package:home_services/app/models/address_model.dart';
import 'package:home_services/app/models/parents/model.dart';

class OrderRequest extends Model {
  String coupon_code;
  Address address;
  String note;
  List<dynamic> service;
  String payment_timing; // Added
  String payment_method; // Added

  OrderRequest(
      String coupon_code,
      String note,
      Address address,
      List<dynamic> service, {
        this.payment_timing,
        this.payment_method,
      }) {
    this.coupon_code = coupon_code;
    this.note = note;
    this.address = address;
    this.service = service;
  }

  @override
  Map<String, dynamic> toJson() {
    var map = new Map<String, dynamic>();
    map["coupon_code"] = coupon_code;
    map["note"] = note;
    map['address'] = address;
    map["service"] = service;

    // Include payment timing and method as specified in backend developer docs
    if (payment_timing != null) {
      map["payment_timing"] = payment_timing;
    }
    if (payment_method != null) {
      map["payment_method"] = payment_method;
    }

    return map;
  }
}