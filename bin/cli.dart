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

/*
dart create -project name-
dart run : run the program
variable in string : ${23+2}
file containing void main(List<String> arguments) must be in : bin folder 
listName.isEmpty : boolean
listName.first : first list value
dart programName -List of arguments-
List<String>? arguments : list can be null -different from empty :[]-
listName.sublist(i) list starting from (i) 0,1,2,3...
final runtime no change, const compile time no change, final -> const
final varType : if later assignement 
[arguments.length > 1 ? arguments.sublist(1) : null] ====== if length > 1 then return sublist(1) else return null
import 'dart:io';
stdin.readLineSync() : read input
arguments.join(' ') : combine to single string with ' ' in between the words
articleTitle = stdin.readLineSync() ?? '' ==== incase empty input '' is given
pubsec.yaml: dependencies/http: ^1.3.0 allowing to use stuff from http
dart pub get : fetches new dependency and makes it available for use in the project
Future<String> : function that will return a string in the future (async function)
async function : function that can perform asynchronous operations and return a Future (for example await)
Uri.https(
      'en.wikipedia.org',
      '/api/rest_v1/page/summary/$articleTitle',
    ); : creates a url from the given authority and path, with the articleTitle as part of the path
response.statusCode == 200 : checks if the HTTP request was successful (status code 200 means OK)
http.get(url) : makes a GET request to the specified URL and returns a Future that completes with the response
await funcName() : waits for the Future returned by funcName(returning Future) to complete and retrieves its result
func calling a func2 that calls func3 (future) doesn't need to be async if it doesn't use await, but if it does use await then it must be async 
*/