import 'package:breaking_series/constant/strings.dart';
import 'package:dio/dio.dart' ;

class CharactersApiSerrvices {
  late Dio dio ;

  CharactersApiSerrvices(){
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true ,
      connectTimeout: Duration(seconds: 15) ,
      receiveTimeout: Duration(seconds: 15) ,
    );

    dio = Dio(options) ; // we give the new instance of dio the base oprions const
  }


  Future<List<dynamic>> getAllCharacters() async {
    try{
      Response response = await dio.get('character');
      print(response.data.toString());
      return response.data ;
  }catch(e){
      print(e.toString());
      return [];
  }
}


}