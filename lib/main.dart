import 'package:dio/dio.dart';

void main() {
  // getEveryThing('tesla');
  getBusinesInUS();
}

void getEveryThing(String q) async {
  final dio = Dio();
  final response = await dio.get(
    'https://newsapi.org/v2/everything?q=$q&from=2026-05-11&sortBy=publishedAt&apiKey=d51e6498b8ce447781c12e8ec62987f5',
  );
  print(response.data);
}

getBusinesInUS() async {
  final dio = Dio();
  final response = await dio.get(
    'https://newsapi.org/v2/everything?q=tesla&from=2026-05-11&sortBy=publishedAt&apiKey=d51e6498b8ce447781c12e8ec62987f5',
  );
  print(response.data);
}
