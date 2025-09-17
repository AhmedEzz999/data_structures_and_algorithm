// Challenge 1: Reverse a List
// Create a function that prints the contents of a list in reverse order.

void main() {}

class Stack<E> {
  final List<E> _storage = [];

  void push(E element) => _storage.add(element);
  E pop() => _storage.removeLast();
  bool get isEmpty => _storage.isEmpty;
}

void printListReversed<E>(List<E> list) {
  final stack = Stack<E>();
  for (E element in list) {
    stack.push(element);
  }
  while (!stack.isEmpty) {
    print(stack.pop());
  }
}
