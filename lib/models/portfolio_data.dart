class PortfolioHolding {
  final String symbol;
  final String companyName;
  final int shares;
  final double averagePrice;
  final double currentPrice;
  final double totalValue;
  final double totalReturn;
  final double totalReturnPercent;

  PortfolioHolding({
    required this.symbol,
    required this.companyName,
    required this.shares,
    required this.averagePrice,
    required this.currentPrice,
  }) : totalValue = shares * currentPrice,
       totalReturn = (currentPrice - averagePrice) * shares,
       totalReturnPercent = ((currentPrice - averagePrice) / averagePrice) * 100;

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'companyName': companyName,
      'shares': shares,
      'averagePrice': averagePrice,
      'currentPrice': currentPrice,
    };
  }

  factory PortfolioHolding.fromJson(Map<String, dynamic> json) {
    return PortfolioHolding(
      symbol: json['symbol'],
      companyName: json['companyName'],
      shares: json['shares'],
      averagePrice: json['averagePrice'].toDouble(),
      currentPrice: json['currentPrice'].toDouble(),
    );
  }
}

class Transaction {
  final String id;
  final String symbol;
  final String type; // 'buy' or 'sell'
  final int shares;
  final double price;
  final double totalAmount;
  final DateTime timestamp;

  Transaction({
    required this.id,
    required this.symbol,
    required this.type,
    required this.shares,
    required this.price,
    required this.timestamp,
  }) : totalAmount = shares * price;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'symbol': symbol,
      'type': type,
      'shares': shares,
      'price': price,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      symbol: json['symbol'],
      type: json['type'],
      shares: json['shares'],
      price: json['price'].toDouble(),
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}

class Portfolio {
  final double cashBalance;
  final List<PortfolioHolding> holdings;
  final List<Transaction> transactions;

  Portfolio({
    required this.cashBalance,
    required this.holdings,
    required this.transactions,
  });

  double get totalValue {
    double holdingsValue = holdings.fold(0, (sum, holding) => sum + holding.totalValue);
    return cashBalance + holdingsValue;
  }

  double get totalReturn {
    return holdings.fold(0, (sum, holding) => sum + holding.totalReturn);
  }

  double get totalReturnPercent {
    if (totalValue == 0) return 0;
    return (totalReturn / (totalValue - totalReturn)) * 100;
  }

  Map<String, dynamic> toJson() {
    return {
      'cashBalance': cashBalance,
      'holdings': holdings.map((h) => h.toJson()).toList(),
      'transactions': transactions.map((t) => t.toJson()).toList(),
    };
  }

  factory Portfolio.fromJson(Map<String, dynamic> json) {
    return Portfolio(
      cashBalance: json['cashBalance'].toDouble(),
      holdings: (json['holdings'] as List)
          .map((h) => PortfolioHolding.fromJson(h))
          .toList(),
      transactions: (json['transactions'] as List)
          .map((t) => Transaction.fromJson(t))
          .toList(),
    );
  }
} 