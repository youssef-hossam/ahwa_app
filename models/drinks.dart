class Drinks {
  String _name;
  String _specialInstructions;

  Drinks(this._name, this._specialInstructions);

  String get name => _name;
  String get specialInstructions => _specialInstructions;

  set name(String value) {
    _name = value;
  }

  set specialInstructions(String value) {
    _specialInstructions = value;
  }

  @override
  String toString() {
    return "$_name ($_specialInstructions)";
  }
}
