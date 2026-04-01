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


  // This api call (get) get all character from the site .
  Future<CharacterResponse> getAllCharacters() async {

    try{
      // the baseUrl is known , so gust we add the endpoint .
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