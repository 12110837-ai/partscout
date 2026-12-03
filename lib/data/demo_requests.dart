class PartRequest {
  final String carBrand;
  final String carModel;
  final String year;
  final String partName;
  final String description;
  String status;

  PartRequest({
    required this.carBrand,
    required this.carModel,
    required this.year,
    required this.partName,
    required this.description,
    this.status = 'Pending',
  });
}

final List<PartRequest> demoRequests = [
  PartRequest(
    carBrand: 'Mercedes',
    carModel: 'C300',
    year: '2018',
    partName: 'Brake Pads',
    description: 'Front brake pads needed',
  ),
  PartRequest(
    carBrand: 'BMW',
    carModel: '320i',
    year: '2020',
    partName: 'Oil Filter',
    description: 'Original oil filter needed',
  ),
];