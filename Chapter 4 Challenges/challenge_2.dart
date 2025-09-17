/*
  Challenge 2: Balance the Parentheses
  Check for balanced parentheses. Given a string, check if there are ( and ) characters,
  and return true if the parentheses in the string are balanced. For example:
  1
  h((e))llo(world)() // balanced parentheses
  2
  (hello world // unbalanced parentheses
*/

void main() {}

class Stack<E> {
  final List<E> _storage = [];

  void push(E element) => _storage.add(element);
  E pop() => _storage.removeLast();
  bool get isEmpty => _storage.isEmpty;
}

bool checkBalancedParentheses(String string) {
  final stack = Stack<String>();
  for (int i = 0; i < string.length; i++) {
    if (string[i] == '(') {
      stack.push(string[i]);
    } else if (string[i] == ')') {
      if (stack.isEmpty) {
        return false;
      }
      stack.pop();
    }
  }
  return stack.isEmpty;
}
