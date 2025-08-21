import 'dart:convert';
import 'dart:io';

void createDirectory() {
  var absolutePath = 'C:\\dart-sdk';
  var dir = Directory('directory');
  // dir.createTempSync()
  // Directory.current // gets current folder content, use listSync() to get this content 
  // FileSystemEntity.isFileSync(path)
  // FileSystemEntity.isDirectorySync(path)
  // ..and almost all same methods like files
}

void writeStreamWithModifiers() async {
  var file = File('data/modifiers.txt');
  file.createSync(recursive: true); // the flag creates all path without exceptions

  if (!file.existsSync()) return;

  await file.writeAsString('some text');
  Stream<String> lines = file.openRead().transform(utf8.decoder).transform(LineSplitter());
  try {
    await for (var line in lines) {
      print(line);
    }
  } catch (err) {
    print('writeStreamWithModifiers $err');
  }
}

void writeStream() {
  var file = File('stream.txt');
  var stream = file.openWrite(mode: FileMode.write);
  stream.writeAll(['hello', 'streams'], ' ');
}

void appendText(String fileName, String text) {
  var file = File(fileName);
  file.writeAsStringSync('\n$text', mode: FileMode.append);
  print(file.readAsStringSync());
}

void createFile() {
  var file = File('sync.txt');
  file.writeAsStringSync('hello, files');
  print(file.readAsStringSync());
}

void main() async {

}