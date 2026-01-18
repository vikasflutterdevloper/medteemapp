class UserModel {
  String? token;
  String? contact;
  String? fullName;
  String? mobileNo;
  String? phone;
  String? image;
  String? businessEmail;
  String? storeCode;
  String? storeName;
  bool? isLogin;

  UserModel({
    this.token,
    this.contact,
    this.fullName,
    this.mobileNo,
    this.phone,
    this.image,
    this.businessEmail,
    this.storeCode,
    this.storeName,
    this.isLogin,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    contact = json['contact'];
    fullName = json['fullName'];
    mobileNo = json['mobileNo'];
    phone = json['phone'];
    image = json['image'];
    businessEmail = json['email'];
    storeCode = json['storeCode'];
    storeName = json['storeName'];
    isLogin = json['isLogin'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['token'] = token;
    data['contact'] = contact;
    data['fullName'] = fullName;
    data['mobileNo'] = mobileNo;
    data['phone'] = phone;
    data['image'] = image;
    data['email'] = businessEmail;
    data['storeCode'] = storeCode;
    data['storeName'] = storeName;
    data['isLogin'] = isLogin;
    return data;
  }
}
