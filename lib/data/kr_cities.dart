// lib/data/kr_cities.dart

class KRCity {
  final String name;   // ชื่อเมือง
  final double lat;    // ละติจูด
  final double lon;    // ลองจิจูด
  const KRCity(this.name, this.lat, this.lon);
}

/// เมืองหลักของประเทศเกาหลีใต้
const krCities = <KRCity>[
  KRCity('Seoul (서울)', 37.5665, 126.9780),
  KRCity('Busan (부산)', 35.1796, 129.0756),
  KRCity('Incheon (인천)', 37.4563, 126.7052),
  KRCity('Daegu (대구)', 35.8714, 128.6014),
  KRCity('Daejeon (대전)', 36.3504, 127.3845),
  KRCity('Gwangju (광주)', 35.1595, 126.8526),
  KRCity('Suwon (수원)', 37.2636, 127.0286),
  KRCity('Ulsan (울산)', 35.5384, 129.3114),
];

/// จังหวัด/เขตปกครองหลัก (Metropolitan + Special cities)
const krMajorRegions = <KRCity>[
  KRCity('Seoul (서울특별시)', 37.5665, 126.9780),
  KRCity('Busan (부산광역시)', 35.1796, 129.0756),
  KRCity('Incheon (인천광역시)', 37.4563, 126.7052),
  KRCity('Daegu (대구광역시)', 35.8714, 128.6014),
  KRCity('Daejeon (대전광역시)', 36.3504, 127.3845),
  KRCity('Gwangju (광주광역시)', 35.1595, 126.8526),
  KRCity('Ulsan (울산광역시)', 35.5384, 129.3114),
  KRCity('Sejong (세종특별자치시)', 36.4800, 127.2890),
  KRCity('Jeju (제주특별자치도)', 33.4996, 126.5312),
];

/// รวมทั้งหมดไว้ใช้ใน Dropdown เดียว
const krCitiesAll = <KRCity>[
  ...krCities,
  ...krMajorRegions,
];
