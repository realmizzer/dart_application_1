import 'package:json_annotation/json_annotation.dart';
// dart run build_runner build

// part 'weapon.g.part';

@JsonSerializable()
class Weapon {
  final String name;
  @JsonKey(name: 'Ammo', defaultValue: 0)
  int? asda;

  // factory Weapon.fromJson(Map<String, dynamic> json) {
  //   return _$WeaponFromJson(json);
  // }

  // Map<String, dynamic> toJson() {
  //   return _$WeaponToJson(this);
  // }

  Weapon(this.name);
}