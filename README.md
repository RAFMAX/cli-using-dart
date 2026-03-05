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
dart create -t package command_runner : 
lib/command_runner.dart:
    library : defines a library, can be imported by other files, and can export other files. 
    export 'src/command_runner_base.dart' : makes the public types and functions from command_runner_base.dart available to users of this library
lib/src/command_runner_base.dart:
    Future<void> : return type this function might do async operations but doesn't return values