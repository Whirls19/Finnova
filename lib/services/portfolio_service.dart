import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/portfolio_data.dart';
import '../models/stock_data.dart';
import 'stock_service.dart';

class PortfolioService {
  static const String _portfolioKey = 'user_portfolio';
  static const double _initialCashBalance = 100000.0; // $100,000 starting balance

  // Get current portfolio
  static Future<Portfolio> getPortfolio() async {
    final prefs = await SharedPreferences.getInstance();
    final portfolioJson = prefs.getString(_portfolioKey);
    
    if (portfolioJson == null) {
      // Create new portfolio with initial cash balance
      final newPortfolio = Portfolio(
        cashBalance: _initialCashBalance,
        holdings: [],
        transactions: [],
      );
      await _savePortfolio(newPortfolio);
      return newPortfolio;
    }
    
    final portfolioData = json.decode(portfolioJson);
    return Portfolio.fromJson(portfolioData);
  }

  // Save portfolio to local storage
  static Future<void> _savePortfolio(Portfolio portfolio) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_portfolioKey, json.encode(portfolio.toJson()));
  }

  // Buy stocks
  static Future<bool> buyStock(String symbol, int shares, double price) async {
    try {
      final portfolio = await getPortfolio();
      final totalCost = shares * price;
      
      // Check if user has enough cash
      if (portfolio.cashBalance < totalCost) {
        throw Exception('Insufficient funds. You need \$${totalCost.toStringAsFixed(2)} but have \$${portfolio.cashBalance.toStringAsFixed(2)}');
      }
      
      // Get company name
      final stockQuote = await StockService.getStockQuote(symbol);
      if (stockQuote == null) {
        throw Exception('Unable to fetch stock data for $symbol');
      }
      
      // Get company overview for the name
      final companyOverview = await StockService.getCompanyOverview(symbol);
      final companyName = companyOverview?['Name'] ?? symbol;
      
      // Create transaction
      final transaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        symbol: symbol,
        type: 'buy',
        shares: shares,
        price: price,
        timestamp: DateTime.now(),
      );
      
      // Update portfolio
      final newCashBalance = portfolio.cashBalance - totalCost;
      final newTransactions = [transaction, ...portfolio.transactions];
      
      // Update or add holding
      final existingHoldingIndex = portfolio.holdings.indexWhere((h) => h.symbol == symbol);
      List<PortfolioHolding> newHoldings = List.from(portfolio.holdings);
      
      if (existingHoldingIndex >= 0) {
        // Update existing holding
        final existingHolding = portfolio.holdings[existingHoldingIndex];
        final totalShares = existingHolding.shares + shares;
        final totalCostBasis = (existingHolding.averagePrice * existingHolding.shares) + totalCost;
        final newAveragePrice = totalCostBasis / totalShares;
        
        newHoldings[existingHoldingIndex] = PortfolioHolding(
          symbol: symbol,
          companyName: companyName,
          shares: totalShares,
          averagePrice: newAveragePrice,
          currentPrice: price,
        );
      } else {
        // Add new holding
        newHoldings.add(PortfolioHolding(
          symbol: symbol,
          companyName: companyName,
          shares: shares,
          averagePrice: price,
          currentPrice: price,
        ));
      }
      
      final updatedPortfolio = Portfolio(
        cashBalance: newCashBalance,
        holdings: newHoldings,
        transactions: newTransactions,
      );
      
      await _savePortfolio(updatedPortfolio);
      return true;
    } catch (e) {
      throw Exception('Failed to buy stock: $e');
    }
  }

  // Sell stocks
  static Future<bool> sellStock(String symbol, int shares, double price) async {
    try {
      final portfolio = await getPortfolio();
      
      // Find the holding
      final holdingIndex = portfolio.holdings.indexWhere((h) => h.symbol == symbol);
      if (holdingIndex < 0) {
        throw Exception('You don\'t own any shares of $symbol');
      }
      
      final holding = portfolio.holdings[holdingIndex];
      if (holding.shares < shares) {
        throw Exception('You only own ${holding.shares} shares of $symbol, but trying to sell $shares');
      }
      
      final totalProceeds = shares * price;
      
      // Create transaction
      final transaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        symbol: symbol,
        type: 'sell',
        shares: shares,
        price: price,
        timestamp: DateTime.now(),
      );
      
      // Update portfolio
      final newCashBalance = portfolio.cashBalance + totalProceeds;
      final newTransactions = [transaction, ...portfolio.transactions];
      
      // Update holdings
      List<PortfolioHolding> newHoldings = List.from(portfolio.holdings);
      
      if (holding.shares == shares) {
        // Sell all shares, remove holding
        newHoldings.removeAt(holdingIndex);
      } else {
        // Sell partial shares, update holding
        newHoldings[holdingIndex] = PortfolioHolding(
          symbol: symbol,
          companyName: holding.companyName,
          shares: holding.shares - shares,
          averagePrice: holding.averagePrice,
          currentPrice: price,
        );
      }
      
      final updatedPortfolio = Portfolio(
        cashBalance: newCashBalance,
        holdings: newHoldings,
        transactions: newTransactions,
      );
      
      await _savePortfolio(updatedPortfolio);
      return true;
    } catch (e) {
      throw Exception('Failed to sell stock: $e');
    }
  }

  // Update current prices for all holdings
  static Future<Portfolio> updatePortfolioPrices() async {
    try {
      final portfolio = await getPortfolio();
      List<PortfolioHolding> updatedHoldings = [];
      
      for (final holding in portfolio.holdings) {
        try {
          final stockQuote = await StockService.getStockQuote(holding.symbol);
          if (stockQuote != null) {
            final currentPrice = double.tryParse(stockQuote['05. price'] ?? '0') ?? holding.currentPrice;
            final updatedHolding = PortfolioHolding(
              symbol: holding.symbol,
              companyName: holding.companyName,
              shares: holding.shares,
              averagePrice: holding.averagePrice,
              currentPrice: currentPrice,
            );
            updatedHoldings.add(updatedHolding);
          } else {
            // If we can't get current price, keep the old one
            updatedHoldings.add(holding);
          }
        } catch (e) {
          // If we can't get current price, keep the old one
          updatedHoldings.add(holding);
        }
      }
      
      final updatedPortfolio = Portfolio(
        cashBalance: portfolio.cashBalance,
        holdings: updatedHoldings,
        transactions: portfolio.transactions,
      );
      
      await _savePortfolio(updatedPortfolio);
      return updatedPortfolio;
    } catch (e) {
      throw Exception('Failed to update portfolio prices: $e');
    }
  }

  // Reset portfolio to initial state
  static Future<void> resetPortfolio() async {
    final newPortfolio = Portfolio(
      cashBalance: _initialCashBalance,
      holdings: [],
      transactions: [],
    );
    await _savePortfolio(newPortfolio);
  }

  // Get transaction history
  static Future<List<Transaction>> getTransactionHistory() async {
    final portfolio = await getPortfolio();
    return portfolio.transactions;
  }

  // Get holding by symbol
  static Future<PortfolioHolding?> getHolding(String symbol) async {
    final portfolio = await getPortfolio();
    try {
      return portfolio.holdings.firstWhere((h) => h.symbol == symbol);
    } catch (e) {
      return null;
    }
  }

  // Get current stock data for trading
  static Future<StockData> getCurrentStockData(String symbol) async {
    final stockQuote = await StockService.getStockQuote(symbol);
    if (stockQuote == null) {
      throw Exception('Unable to fetch stock data for $symbol');
    }
    return StockData.fromQuote(stockQuote);
  }
} 