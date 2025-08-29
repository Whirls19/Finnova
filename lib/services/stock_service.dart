import 'dart:convert';
import 'package:http/http.dart' as http;

class StockService {
  static const String _apiKey = 'HYQZCDDHVF20VS8X';
  static const String _baseUrl = 'https://www.alphavantage.co/query';

  // Get real-time stock quote using Yahoo Finance API
  static Future<Map<String, dynamic>?> getStockQuote(String symbol) async {
    try {
      final response = await http.get(
        Uri.parse('https://query1.finance.yahoo.com/v8/finance/chart/$symbol?interval=1d&range=1d'),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['chart'] != null && data['chart']['result'] != null) {
          final result = data['chart']['result'][0];
          final meta = result['meta'];
          final indicators = result['indicators']['quote'][0];
          
                     // Convert Yahoo format to Alpha Vantage format
           final currentPrice = meta['regularMarketPrice'] ?? 0.0;
           final previousClose = meta['previousClose'] ?? 0.0;
           final change = currentPrice - previousClose;
           final changePercent = previousClose > 0 ? (change / previousClose * 100) : 0.0;
           final volume = indicators['volume'] ?? 0;
           
           return {
             '01. symbol': symbol,
             '05. price': currentPrice.toString(),
             '09. change': change.toString(),
             '10. change percent': '${changePercent.toStringAsFixed(2)}%',
             '06. volume': volume.toString(),
             '08. previous close': previousClose.toString(),
           };
        }
      }
      return null;
    } catch (e) {
      print('Error fetching stock quote: $e');
      return null;
    }
  }

  // Get multiple stock quotes (for market overview) using Yahoo Finance
  static Future<List<Map<String, dynamic>>> getMarketOverview() async {
    final symbols = ['AAPL', 'GOOGL', 'MSFT', 'TSLA', 'AMZN', 'META'];
    List<Map<String, dynamic>> results = [];

    for (String symbol in symbols) {
      try {
        final quote = await getStockQuote(symbol);
        if (quote != null) {
          results.add({
            'symbol': symbol,
            'price': double.tryParse(quote['05. price'] ?? '0') ?? 0.0,
            'change': double.tryParse(quote['09. change'] ?? '0') ?? 0.0,
            'changePercent': quote['10. change percent'] ?? '0%',
            'volume': quote['06. volume'] ?? '0',
            'previousClose': double.tryParse(quote['08. previous close'] ?? '0') ?? 0.0,
          });
        }
        // Add small delay to be respectful
        await Future.delayed(Duration(milliseconds: 100));
      } catch (e) {
        print('Error fetching $symbol: $e');
      }
    }

    return results;
  }

  // Search for stocks using Yahoo Finance API (free alternative)
  static Future<List<Map<String, dynamic>>> searchStocks(String query) async {
    try {
      print('Searching for stocks with query: $query');
      
      // Use Yahoo Finance API for search
      final response = await http.get(
        Uri.parse('https://query1.finance.yahoo.com/v1/finance/search?q=$query&quotesCount=10&newsCount=0'),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
        },
      );

      print('Search response status: ${response.statusCode}');
      print('Search response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('Parsed search data: $data');
        
        if (data['quotes'] != null) {
          final quotes = List<Map<String, dynamic>>.from(data['quotes']);
          print('Found ${quotes.length} search results');
          
                     // Convert Yahoo format to our expected format
           return quotes.map((quote) => {
             '1. symbol': quote['symbol']?.toString() ?? '',
             '2. name': quote['longname']?.toString() ?? quote['shortname']?.toString() ?? '',
             '3. type': quote['quoteType']?.toString() ?? 'EQUITY',
             '4. region': quote['market']?.toString() ?? 'US',
             '5. marketOpen': '09:30',
             '6. marketClose': '16:00',
             '7. timezone': 'UTC-05',
             '8. currency': quote['currency']?.toString() ?? 'USD',
             '9. matchScore': (quote['score'] ?? 0.0).toString(),
           }).toList();
        } else {
          print('No quotes found in response');
        }
      } else {
        print('Search request failed with status: ${response.statusCode}');
      }
      return [];
    } catch (e) {
      print('Error searching stocks: $e');
      return [];
    }
  }

  // Get company overview
  static Future<Map<String, dynamic>?> getCompanyOverview(String symbol) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl?function=OVERVIEW&symbol=$symbol&apikey=$_apiKey'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['Symbol'] != null) {
          return data;
        }
      }
      return null;
    } catch (e) {
      print('Error fetching company overview: $e');
      return null;
    }
  }

  // Get intraday data for charts using Yahoo Finance API
  static Future<List<Map<String, dynamic>>> getIntradayData(String symbol, [String timeframe = '1d']) async {
    try {
      print('Fetching chart data for $symbol with timeframe: $timeframe');
      
      // Map timeframes to Yahoo Finance parameters
      String interval = '5m';
      String range = '1d';
      
      switch (timeframe) {
        case '1D':
          interval = '5m';
          range = '1d';
          break;
        case '1W':
          interval = '15m';
          range = '5d';
          break;
        case '1M':
          interval = '1h';
          range = '1mo';
          break;
        case '3M':
          interval = '1d';
          range = '3mo';
          break;
        case '1Y':
          interval = '1d';
          range = '1y';
          break;
      }
      
      final response = await http.get(
        Uri.parse('https://query1.finance.yahoo.com/v8/finance/chart/$symbol?interval=$interval&range=$range'),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
        },
      );

      print('Chart data response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('Chart data response: $data');
        
        if (data['chart'] != null && data['chart']['result'] != null) {
          final result = data['chart']['result'][0];
          final timestamps = result['timestamp'] as List<dynamic>?;
          final indicators = result['indicators'];
          
          if (timestamps != null && indicators != null) {
            final quote = indicators['quote']?[0];
            if (quote != null) {
              final opens = quote['open'] as List<dynamic>? ?? [];
              final highs = quote['high'] as List<dynamic>? ?? [];
              final lows = quote['low'] as List<dynamic>? ?? [];
              final closes = quote['close'] as List<dynamic>? ?? [];
              final volumes = quote['volume'] as List<dynamic>? ?? [];
              
              List<Map<String, dynamic>> results = [];
              
              for (int i = 0; i < timestamps.length; i++) {
                // Skip if any required data is null
                if (i < closes.length && closes[i] != null) {
                  results.add({
                    'timestamp': DateTime.fromMillisecondsSinceEpoch(timestamps[i] * 1000).toString(),
                    'open': (i < opens.length && opens[i] != null) ? opens[i].toDouble() : 0.0,
                    'high': (i < highs.length && highs[i] != null) ? highs[i].toDouble() : 0.0,
                    'low': (i < lows.length && lows[i] != null) ? lows[i].toDouble() : 0.0,
                    'close': closes[i].toDouble(),
                    'volume': (i < volumes.length && volumes[i] != null) ? volumes[i].toInt() : 0,
                  });
                }
              }
              
              print('Processed ${results.length} chart data points');
              return results;
            }
          }
        }
      }
      
      print('No chart data available');
      return [];
    } catch (e) {
      print('Error fetching chart data: $e');
      return [];
    }
  }
} 
