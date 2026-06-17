class TempleModel {
  final String id;
  final String name;
  final String deityName;
  final double defaultAbhishekamFee;
  final double defaultPlatformFee;
  final double defaultGst;
  final double defaultPrasadamFee;

  TempleModel({
    required this.id,
    required this.name,
    required this.deityName,
    required this.defaultAbhishekamFee,
    required this.defaultPlatformFee,
    required this.defaultGst,
    required this.defaultPrasadamFee,
  });

  factory TempleModel.fromJson(Map<String, dynamic> json) {
    return TempleModel(
      id: json['id'] as String,
      name: json['name'] as String,
      deityName: json['deity_name'] as String,
      defaultAbhishekamFee: (json['default_abhishekam_fee'] as num).toDouble(),
      defaultPlatformFee: (json['default_platform_fee'] as num).toDouble(),
      defaultGst: (json['default_gst'] as num).toDouble(),
      defaultPrasadamFee: (json['default_prasadam_fee'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'deity_name': deityName,
      'default_abhishekam_fee': defaultAbhishekamFee,
      'default_platform_fee': defaultPlatformFee,
      'default_gst': defaultGst,
      'default_prasadam_fee': defaultPrasadamFee,
    };
  }
}
