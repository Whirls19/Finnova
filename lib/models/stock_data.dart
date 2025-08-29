class StockData {
  final String symbol;
  final double price;
  final double change;
  final String changePercent;
  final String volume;
  final double previousClose;
  final String? companyName;
  final String? sector;
  final String? industry;

  StockData({
    required this.symbol,
    required this.price,
    required this.change,
    required this.changePercent,
    required this.volume,
    required this.previousClose,
    this.companyName,
    this.sector,
    this.industry,
  });

  factory StockData.fromApi(Map<String, dynamic> data) {
    return StockData(
      symbol: data['symbol'] ?? '',
      price: (data['price'] is double) ? data['price'] : double.tryParse(data['price']?.toString() ?? '0') ?? 0.0,
      change: (data['change'] is double) ? data['change'] : double.tryParse(data['change']?.toString() ?? '0') ?? 0.0,
      changePercent: data['changePercent']?.toString() ?? '0%',
      volume: data['volume']?.toString() ?? '0',
      previousClose: (data['previousClose'] is double) ? data['previousClose'] : double.tryParse(data['previousClose']?.toString() ?? '0') ?? 0.0,
      companyName: data['companyName'],
      sector: data['sector'],
      industry: data['industry'],
    );
  }

  factory StockData.fromQuote(Map<String, dynamic> quote) {
    return StockData(
      symbol: quote['01. symbol'] ?? '',
      price: double.tryParse(quote['05. price'] ?? '0') ?? 0.0,
      change: double.tryParse(quote['09. change'] ?? '0') ?? 0.0,
      changePercent: quote['10. change percent'] ?? '0%',
      volume: quote['06. volume'] ?? '0',
      previousClose: double.tryParse(quote['08. previous close'] ?? '0') ?? 0.0,
    );
  }

  bool get isPositive => change >= 0;
  bool get isNegative => change < 0;

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';
  String get formattedChange => change >= 0 ? '+${change.toStringAsFixed(2)}' : change.toStringAsFixed(2);
  String get formattedChangePercent => change >= 0 ? '+$changePercent' : changePercent;
}

class StockSearchResult {
  final String symbol;
  final String name;
  final String type;
  final String region;
  final String marketOpen;
  final String marketClose;
  final String timezone;
  final String currency;
  final double matchScore;

  StockSearchResult({
    required this.symbol,
    required this.name,
    required this.type,
    required this.region,
    required this.marketOpen,
    required this.marketClose,
    required this.timezone,
    required this.currency,
    required this.matchScore,
  });

  factory StockSearchResult.fromApi(Map<String, dynamic> data) {
    return StockSearchResult(
      symbol: data['1. symbol'] ?? '',
      name: data['2. name'] ?? '',
      type: data['3. type'] ?? '',
      region: data['4. region'] ?? '',
      marketOpen: data['5. marketOpen'] ?? '',
      marketClose: data['6. marketClose'] ?? '',
      timezone: data['7. timezone'] ?? '',
      currency: data['8. currency'] ?? '',
      matchScore: double.tryParse(data['9. matchScore'] ?? '0') ?? 0.0,
    );
  }
}

class IntradayData {
  final String timestamp;
  final double open;
  final double high;
  final double low;
  final double close;
  final int volume;

  IntradayData({
    required this.timestamp,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
  });

  factory IntradayData.fromApi(Map<String, dynamic> data) {
    return IntradayData(
      timestamp: data['timestamp'] ?? '',
      open: (data['open'] is double) ? data['open'] : double.tryParse(data['open']?.toString() ?? '0') ?? 0.0,
      high: (data['high'] is double) ? data['high'] : double.tryParse(data['high']?.toString() ?? '0') ?? 0.0,
      low: (data['low'] is double) ? data['low'] : double.tryParse(data['low']?.toString() ?? '0') ?? 0.0,
      close: (data['close'] is double) ? data['close'] : double.tryParse(data['close']?.toString() ?? '0') ?? 0.0,
      volume: (data['volume'] is int) ? data['volume'] : int.tryParse(data['volume']?.toString() ?? '0') ?? 0,
    );
  }
} 
