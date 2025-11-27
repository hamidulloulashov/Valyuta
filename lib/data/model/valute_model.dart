class ValuteModel {
  final String code;
  final String name;
  final String flag;
  final double rate;
  final String? cbuCode; 
  ValuteModel({
    required this.code,
    required this.name,
    required this.flag,
    required this.rate,
    this.cbuCode,
  });

  factory ValuteModel.fromJson(Map<String, dynamic> json) {
    return ValuteModel(
      code: json['code'] as String,
      name: json['name'] as String,
      flag: json['flag'] as String,
      rate: (json['rate'] as num).toDouble(),
      cbuCode: json['cbu_code'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'flag': flag,
      'rate': rate,
      'cbu_code': cbuCode,
    };
  }

  ValuteModel copyWith({
    String? code,
    String? name,
    String? flag,
    double? rate,
    String? cbuCode,
  }) {
    return ValuteModel(
      code: code ?? this.code,
      name: name ?? this.name,
      flag: flag ?? this.flag,
      rate: rate ?? this.rate,
      cbuCode: cbuCode ?? this.cbuCode,
    );
  }

  @override
  String toString() {
    return 'ValuteModel(code: $code, name: $name, rate: $rate)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ValuteModel && other.code == code;
  }

  @override
  int get hashCode => code.hashCode;
}