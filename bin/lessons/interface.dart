// without the keyword 'abstract', 'add' method should be implemented
abstract interface class IVault {
  void add();
}

// dollar can extends by Vault because they are placing in the same file. it must implements!
class Dollar extends IVault {
  @override
  void add() {}
}