class Vault {
  late final int _value;

  Vault._(this._value);

  Vault operator +(Vault vault) {
    return Vault._(_value + vault._value);
  }

  // unary minus
  Vault operator -() {
    return -Vault._(-_value);
  }
}