// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Modelscan {
  String result;
  Modelscan({
    required this.result,
  });
  
  

  Modelscan copyWith({
    String? result,
  }) {
    return Modelscan(
      result: result ?? this.result,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'result': result,
    };
  }

  factory Modelscan.fromMap(Map<String, dynamic> map) {
    return Modelscan(
      result: map['result'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Modelscan.fromJson(String source) => Modelscan.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Modelscan(result: $result)';

  @override
  bool operator ==(covariant Modelscan other) {
    if (identical(this, other)) return true;
  
    return 
      other.result == result;
  }

  @override
  int get hashCode => result.hashCode;
}
