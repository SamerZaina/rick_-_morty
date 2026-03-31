import 'package:breaking_series/constant/strings.dart';
import 'package:dio/dio.dart' ;

import '../models/character.dart';

class CharactersApiServices {
  late Dio dio ;

  CharactersApiServices(){
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true ,
      connectTimeout: Duration(seconds: 15) ,
      receiveTimeout: Duration(seconds: 15) ,
    );

    dio = Dio(options) ; // we give the new instance of dio the base oprions const
  }


  Future<CharacterResponse> getAllCharacters() async {

    try{
      Response response = await dio.get('character');
      print(response.data.toString());
      return CharacterResponse.fromJson(response.data);
  }catch(e){
      print(e.toString());
      return CharacterResponse(character: []);
  }
    print("REQUEST URL: ${dio.options.baseUrl}character");
}


}