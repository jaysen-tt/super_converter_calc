import 'package:flutter/foundation.dart';

enum UnitType {
  length,
  weight,
  temperature,
  area,
  volume,
  speed,
  data,
  currency, // Added for real-time currency
}

class Unit {
  final String name;
  final String symbol;
  final double factor; // Conversion factor to base unit
  final double offset; // For temperature and time (UTC offset reversed)
  final String? code; // Added for currency code (e.g. CNY, USD)

  const Unit({
    required this.name,
    required this.symbol,
    required this.factor,
    this.offset = 0.0,
    this.code,
  });

  // Create a copy with updated factor
  Unit copyWith({double? factor}) {
    return Unit(
      name: name,
      symbol: symbol,
      factor: factor ?? this.factor,
      offset: offset,
      code: code,
    );
  }
}

class UnitCategory {
  final UnitType type;
  final String name;
  final List<Unit> units;
  final Unit baseUnit;

  const UnitCategory({
    required this.type,
    required this.name,
    required this.units,
    required this.baseUnit,
  });

  UnitCategory copyWith({List<Unit>? units}) {
    return UnitCategory(
      type: type,
      name: name,
      units: units ?? this.units,
      baseUnit: baseUnit,
    );
  }
}

class UnitData {
  static const List<UnitCategory> categories = [
    UnitCategory(
      type: UnitType.currency,
      name: '货币',
      baseUnit: Unit(name: '美元', symbol: '\$', factor: 1.0, code: 'USD'),
      units: [
        Unit(name: '人民币', symbol: '¥', factor: 0.138, code: 'CNY'),
        Unit(name: '美元', symbol: '\$', factor: 1.0, code: 'USD'),
        Unit(name: '欧元', symbol: '€', factor: 1.08, code: 'EUR'),
        Unit(name: '日元', symbol: '¥', factor: 0.0065, code: 'JPY'),
        Unit(name: '英镑', symbol: '£', factor: 1.27, code: 'GBP'),
        Unit(name: '港币', symbol: 'HK\$', factor: 0.128, code: 'HKD'),
        Unit(name: '澳元', symbol: 'A\$', factor: 0.65, code: 'AUD'),
        Unit(name: '加元', symbol: 'C\$', factor: 0.73, code: 'CAD'),
        Unit(name: '瑞士法郎', symbol: 'Fr', factor: 1.10, code: 'CHF'),
        Unit(name: '瑞典克朗', symbol: 'kr', factor: 0.095, code: 'SEK'),
        Unit(name: '挪威克朗', symbol: 'kr', factor: 0.093, code: 'NOK'),
        Unit(name: '丹麦克朗', symbol: 'kr', factor: 0.14, code: 'DKK'),
        Unit(name: '新加坡元', symbol: 'S\$', factor: 0.74, code: 'SGD'),
        Unit(name: '新西兰元', symbol: 'NZ\$', factor: 0.60, code: 'NZD'),
        Unit(name: '韩元', symbol: '₩', factor: 0.00075, code: 'KRW'),
        Unit(name: '泰铢', symbol: '฿', factor: 0.027, code: 'THB'),
        Unit(name: '越南盾', symbol: '₫', factor: 0.00004, code: 'VND'),
        Unit(name: '马来西亚林吉特', symbol: 'RM', factor: 0.21, code: 'MYR'),
        Unit(name: '印度尼西亚盾', symbol: 'Rp', factor: 0.000064, code: 'IDR'),
        Unit(name: '印度卢比', symbol: '₹', factor: 0.012, code: 'INR'),
        Unit(name: '菲律宾比索', symbol: '₱', factor: 0.017, code: 'PHP'),
        Unit(name: '台币', symbol: 'NT\$', factor: 0.031, code: 'TWD'),
        Unit(name: '澳门元', symbol: 'MOP\$', factor: 0.124, code: 'MOP'),
        Unit(name: '俄罗斯卢布', symbol: '₽', factor: 0.011, code: 'RUB'),
        Unit(name: '巴西雷亚尔', symbol: 'R\$', factor: 0.18, code: 'BRL'),
        Unit(name: '墨西哥比索', symbol: '\$', factor: 0.05, code: 'MXN'),
        Unit(name: '南非兰特', symbol: 'R', factor: 0.053, code: 'ZAR'),
        Unit(name: '土耳其里拉', symbol: '₺', factor: 0.03, code: 'TRY'),
        Unit(name: '沙特里亚尔', symbol: '﷼', factor: 0.266, code: 'SAR'),
        Unit(name: '阿联酋迪拉姆', symbol: 'د.إ', factor: 0.272, code: 'AED'),
        Unit(name: '波兰兹罗提', symbol: 'zł', factor: 0.25, code: 'PLN'),
        Unit(name: '匈牙利福林', symbol: 'Ft', factor: 0.0027, code: 'HUF'),
        Unit(name: '捷克克朗', symbol: 'Kč', factor: 0.042, code: 'CZK'),
        Unit(name: '以色列新谢克尔', symbol: '₪', factor: 0.27, code: 'ILS'),
        Unit(name: '罗马尼亚列伊', symbol: 'lei', factor: 0.21, code: 'RON'),
        Unit(name: '保加利亚列弗', symbol: 'лв', factor: 0.55, code: 'BGN'),
        Unit(name: '冰岛克朗', symbol: 'kr', factor: 0.0072, code: 'ISK'),
      ],
    ),
    UnitCategory(
      type: UnitType.length,
      name: '长度',
      baseUnit: Unit(name: '米', symbol: 'm', factor: 1.0),
      units: [
        Unit(name: '千米', symbol: 'km', factor: 1000.0),
        Unit(name: '百米', symbol: 'hm', factor: 100.0),
        Unit(name: '十米', symbol: 'dam', factor: 10.0),
        Unit(name: '米', symbol: 'm', factor: 1.0),
        Unit(name: '分米', symbol: 'dm', factor: 0.1),
        Unit(name: '厘米', symbol: 'cm', factor: 0.01),
        Unit(name: '毫米', symbol: 'mm', factor: 0.001),
        Unit(name: '微米', symbol: 'µm', factor: 1e-6),
        Unit(name: '纳米', symbol: 'nm', factor: 1e-9),
        Unit(name: '皮米', symbol: 'pm', factor: 1e-12),
        Unit(name: '里', symbol: 'li', factor: 500.0),
        Unit(name: '丈', symbol: 'zhang', factor: 3.333333),
        Unit(name: '尺', symbol: 'chi', factor: 0.333333),
        Unit(name: '寸', symbol: 'cun', factor: 0.033333),
        Unit(name: '分', symbol: 'fen', factor: 0.003333),
        Unit(name: '厘', symbol: 'li(s)', factor: 0.000333),
        Unit(name: '英里', symbol: 'mi', factor: 1609.344),
        Unit(name: '弗隆', symbol: 'fur', factor: 201.168),
        Unit(name: '码', symbol: 'yd', factor: 0.9144),
        Unit(name: '英尺', symbol: 'ft', factor: 0.3048),
        Unit(name: '英寸', symbol: 'in', factor: 0.0254),
        Unit(name: '海里', symbol: 'nmi', factor: 1852.0),
        Unit(name: '光年', symbol: 'ly', factor: 9.4607e15),
        Unit(name: '天文单位', symbol: 'AU', factor: 1.496e11),
        Unit(name: '秒差距', symbol: 'pc', factor: 3.0857e16),
      ],
    ),
    UnitCategory(
      type: UnitType.weight,
      name: '重量',
      baseUnit: Unit(name: '千克', symbol: 'kg', factor: 1.0),
      units: [
        Unit(name: '吨', symbol: 't', factor: 1000.0),
        Unit(name: '千克', symbol: 'kg', factor: 1.0),
        Unit(name: '公担', symbol: 'hg', factor: 0.1),
        Unit(name: '克', symbol: 'g', factor: 0.001),
        Unit(name: '毫克', symbol: 'mg', factor: 1e-6),
        Unit(name: '微克', symbol: 'µg', factor: 1e-9),
        Unit(name: '纳克', symbol: 'ng', factor: 1e-12),
        Unit(name: '担', symbol: 'dan', factor: 50.0),
        Unit(name: '斤', symbol: 'jin', factor: 0.5),
        Unit(name: '两', symbol: 'liang', factor: 0.05),
        Unit(name: '钱', symbol: 'qian', factor: 0.005),
        Unit(name: '长吨', symbol: 'lt', factor: 1016.05),
        Unit(name: '短吨', symbol: 'st', factor: 907.185),
        Unit(name: '英担', symbol: 'cwt', factor: 50.8023),
        Unit(name: '磅', symbol: 'lb', factor: 0.453592),
        Unit(name: '盎司', symbol: 'oz', factor: 0.0283495),
        Unit(name: '金衡盎司', symbol: 'ozt', factor: 0.0311035),
        Unit(name: '药衡盎司', symbol: 'ap oz', factor: 0.0311035),
        Unit(name: '克拉', symbol: 'ct', factor: 0.0002),
        Unit(name: '格令', symbol: 'gr', factor: 0.0000648),
      ],
    ),
    UnitCategory(
      type: UnitType.area,
      name: '面积',
      baseUnit: Unit(name: '平方米', symbol: 'm²', factor: 1.0),
      units: [
        Unit(name: '平方千米', symbol: 'km²', factor: 1e6),
        Unit(name: '公顷', symbol: 'ha', factor: 10000.0),
        Unit(name: '公亩', symbol: 'are', factor: 100.0),
        Unit(name: '平方米', symbol: 'm²', factor: 1.0),
        Unit(name: '平方分米', symbol: 'dm²', factor: 0.01),
        Unit(name: '平方厘米', symbol: 'cm²', factor: 0.0001),
        Unit(name: '平方毫米', symbol: 'mm²', factor: 1e-6),
        Unit(name: '平方里', symbol: 'sq li', factor: 250000.0),
        Unit(name: '亩', symbol: 'mu', factor: 666.667),
        Unit(name: '分(地)', symbol: 'fen', factor: 66.6667),
        Unit(name: '厘(地)', symbol: 'li', factor: 6.6667),
        Unit(name: '平方丈', symbol: 'sq zhang', factor: 11.1111),
        Unit(name: '平方尺', symbol: 'sq chi', factor: 0.111111),
        Unit(name: '平方寸', symbol: 'sq cun', factor: 0.001111),
        Unit(name: '平方英里', symbol: 'sq mi', factor: 2.59e6),
        Unit(name: '英亩', symbol: 'ac', factor: 4046.86),
        Unit(name: '平方码', symbol: 'sq yd', factor: 0.836127),
        Unit(name: '平方英尺', symbol: 'sq ft', factor: 0.092903),
        Unit(name: '平方英寸', symbol: 'sq in', factor: 0.00064516),
        Unit(name: '平方海里', symbol: 'sq nmi', factor: 3429904.0),
      ],
    ),
    UnitCategory(
      type: UnitType.volume,
      name: '体积',
      baseUnit: Unit(name: '升', symbol: 'L', factor: 1.0),
      units: [
        Unit(name: '立方米', symbol: 'm³', factor: 1000.0),
        Unit(name: '升', symbol: 'L', factor: 1.0),
        Unit(name: '毫升', symbol: 'mL', factor: 0.001),
        Unit(name: '加仑(美)', symbol: 'gal', factor: 3.78541),
        Unit(name: '液盎司(美)', symbol: 'fl oz', factor: 0.0295735),
      ],
    ),
    UnitCategory(
      type: UnitType.speed,
      name: '速度',
      baseUnit: Unit(name: '米/秒', symbol: 'm/s', factor: 1.0),
      units: [
        Unit(name: '光速', symbol: 'c', factor: 299792458.0),
        Unit(name: '马赫', symbol: 'Ma', factor: 340.3),
        Unit(name: '千米/时', symbol: 'km/h', factor: 0.277778),
        Unit(name: '米/秒', symbol: 'm/s', factor: 1.0),
        Unit(name: '米/分', symbol: 'm/min', factor: 0.016667),
        Unit(name: '厘米/秒', symbol: 'cm/s', factor: 0.01),
        Unit(name: '毫米/秒', symbol: 'mm/s', factor: 0.001),
        Unit(name: '英里/时', symbol: 'mph', factor: 0.44704),
        Unit(name: '节', symbol: 'kn', factor: 0.514444),
        Unit(name: '英尺/秒', symbol: 'ft/s', factor: 0.3048),
        Unit(name: '英寸/秒', symbol: 'in/s', factor: 0.0254),
        Unit(name: '里/时', symbol: 'li/h', factor: 0.138889), // 500m / 3600s
        Unit(name: '尺/秒', symbol: 'chi/s', factor: 0.333333),
      ],
    ),
    UnitCategory(
      type: UnitType.temperature,
      name: '温度',
      baseUnit: Unit(name: '摄氏度', symbol: '°C', factor: 1.0),
      units: [
        Unit(name: '摄氏度', symbol: '°C', factor: 1.0),
        Unit(name: '华氏度', symbol: '°F', factor: 0.55555555, offset: -32.0),
        Unit(name: '开尔文', symbol: 'K', factor: 1.0, offset: -273.15),
      ],
    ),
  ];
}
