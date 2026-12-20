class DemoProfile {
  const DemoProfile({
    required this.vehicleName,
    required this.vehicleBrand,
    required this.vehicleModel,
    required this.vehicleType,
    required this.licensePlate,
    required this.totalKm,
    required this.professionalKm,
    required this.calculatedIk,
    required this.reimbursedIk,
    required this.energyCost,
    required this.cashback,
    required this.consumption,
    required this.rangeKm,
    required this.batteryPercent,
  });

  final String vehicleName;
  final String vehicleBrand;
  final String vehicleModel;
  final String vehicleType;
  final String licensePlate;
  final int totalKm;
  final int professionalKm;
  final double calculatedIk;
  final double reimbursedIk;
  final double energyCost;
  final double cashback;
  final double consumption;
  final int rangeKm;
  final int batteryPercent;
}

const demoProfiles = <DemoProfile>[
  DemoProfile(
    vehicleName: 'Citroën ë-C3 urbaine',
    vehicleBrand: 'Citroën',
    vehicleModel: 'ë-C3',
    vehicleType: 'Électrique',
    licensePlate: 'GE-320-WC',
    totalKm: 18420,
    professionalKm: 7420,
    calculatedIk: 2847,
    reimbursedIk: 2712,
    energyCost: 463,
    cashback: 184,
    consumption: 16.8,
    rangeKm: 238,
    batteryPercent: 68,
  ),
  DemoProfile(
    vehicleName: 'Peugeot 3008 hybride',
    vehicleBrand: 'Peugeot',
    vehicleModel: '3008 Hybrid',
    vehicleType: 'Hybride',
    licensePlate: 'LV-847-KT',
    totalKm: 32180,
    professionalKm: 12150,
    calculatedIk: 4186,
    reimbursedIk: 3985,
    energyCost: 1268,
    cashback: 92,
    consumption: 5.4,
    rangeKm: 890,
    batteryPercent: 82,
  ),
];
