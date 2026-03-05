import 'dart:io';
import 'package:http/http.dart' as http;
const version = '0.0.1';

Future<String> getWikiArticle(String articleTitle) async {
  final url = Uri.https(
    'en.wikipedia.org',
    '/api/rest_v1/page/summary/$articleTitle',
  );
  
  final response = await http.get(url);

  if (response.statusCode == 200){
    return response.body;
  }

  return 'Error fetching article: $articleTitle. Status code: ${response.statusCode}';
}

void searchWiki(List<String>? arguments) async {
  final String? articleTitle;
  if (arguments == null || arguments.isEmpty){
    print("provide article title :");
    articleTitle = stdin.readLineSync() ?? '';
    if (articleTitle.isEmpty){
      print("Article title cannot be empty");
      return;
    }
  }else {
    articleTitle = arguments.join(' ');
  }
  String articleInfo = await getWikiArticle(articleTitle);
  print(articleInfo);
}

void printUsage(){
  print("the following commands are available : 'help', 'version', 'search <article-title>'");
}
void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help'){
    printUsage();
  }
  else if(arguments.first == 'version'){
    print("Dart CLI version : $version");
  }else if (arguments.first == 'search'){
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWiki(inputArgs);
  } else {
    printUsage();
  }
}