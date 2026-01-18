import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user_model/user_model.dart';

class UserPreference{
  Future<bool> saveUser(UserModel responseModel)async{
    SharedPreferences appSp =await SharedPreferences.getInstance();

    appSp.setString('token', responseModel.token.toString());
    appSp.setString('contact', responseModel.contact.toString());
    appSp.setString('fullName', responseModel.fullName.toString());
    appSp.setString('mobileNo', responseModel.mobileNo.toString());
    appSp.setString('phone', responseModel.phone.toString());
    appSp.setString('storeCode', responseModel.storeCode.toString());
    appSp.setString('storeName', responseModel.storeName.toString());
    appSp.setString('image', responseModel.image.toString());
    appSp.setString('email', responseModel.businessEmail.toString());
    appSp.setBool('isLogin', responseModel.isLogin!);
    return true;
  }
  Future<UserModel> getUser(userModel) async{
    SharedPreferences appSp= await SharedPreferences.getInstance();
    String? token = appSp.getString('token');
    String? contact=appSp.getString('contact');
    String? fullName=appSp.getString('fullName');
    String? mobileNo=appSp.getString('mobileNo');
    String? phone=appSp.getString('phone');
    String? storeCode=appSp.getString('storeCode');
    String? storeName=appSp.getString('storeName');
    String? image=appSp.getString('image');
    String? email=appSp.getString('email');
    bool?isLogin=appSp.getBool('isLogin');
    return UserModel(
      token: token,
      contact: contact,
      fullName: fullName,
      mobileNo: mobileNo,
      phone: phone,
      storeCode: storeCode,
      storeName: storeName,
      image: image,
      businessEmail: email,
      isLogin: isLogin,
    );

  }
  Future<bool> removeUser() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    await sp.clear();
    Get.delete<UserPreference>();
    return true;
  }


}
