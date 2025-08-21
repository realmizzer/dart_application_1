class Item {}

class Book extends Item {}

class Box<T extends Item> {
  List<T> item;

  Box(this.item);
}

T getElem<T>(T item) {
  return item;
}

void main() {
  var book = <Book>[];
  var box = Box<Book>(book);
}