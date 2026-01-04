import 'package:http/http.dart' as http;
import 'package:http/http.dart' as HttpMethod;

class Http {

  static final Http _singleton = Http._internal();

  factory Http() {
    return _singleton;
  }

  Http._internal();

   Future<http.Response?> request(String url, {required var method, dynamic body,String? query}) async {
    String u = url  ;
    if(query !=null){
      u +=  "?$query";
    }
    Uri? uri = Uri.parse(u);
    http.Response response;
    Map<String,String> header = {"content-type": 'application/json'};

    try {
      switch (method) {
        case HttpMethod.get:
          return await http.get(
            uri,
            headers: header,
          ).catchError((e,s){
            throw s;
          });
        case HttpMethod.post:
         return await http.post(uri, headers: {"content-type": 'application/json'}, body: body).onError((e,s){
           throw s;
         });

        case HttpMethod.put:
          return null;
        case HttpMethod.delete:
        // TODO: Handle this case.
        case HttpMethod.patch:
        // TODO: Handle this case.
      }
    } catch (e) {
      rethrow;
    }
    return null;
  }
}
