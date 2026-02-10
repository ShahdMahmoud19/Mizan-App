class AqsatModel {
  final String aqsat;
  final String date;
  final String notes;

  AqsatModel({required this.aqsat, required this.date, required this.notes});
  Map<String, dynamic> toJson() {
    return {'aqsat': aqsat, 'date': date, 'notes': notes};
  }

  factory AqsatModel.fromJson(Map<String, dynamic> json) {
    return AqsatModel(
      aqsat: json['aqsat'],
      date: json['date'],
      notes: json['notes'],
    );
  }
}
