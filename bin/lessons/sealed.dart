// part <of> 'filepath'
// /\ uses for a scope sealed classes
// 'of' is for child classes

// sealed cares about all implement situations and must be places in a same scope/lib
sealed class Money {}

class RUB extends Money {}
class USD extends Money {}
class EUR extends Money {}

void main () {
  Money money = RUB();

  // switch-case is working only with all of this vaults
  switch (money) {
    case RUB():
      print('RUB');
    case USD():
      print('USD');
    case EUR():
      print('EUR');
  }
}