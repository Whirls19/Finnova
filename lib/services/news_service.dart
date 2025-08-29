import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsService {
  // MarketAux API for All and Finance tabs
  static const String _marketAuxApiKey = 'zpFCSVVIRs3lLeV41DAygbh1QSCr1b5M8uz1Y2Sw';
  static const String _marketAuxBaseUrl = 'https://api.marketaux.com/v1';
  
  // NewsAPI for Business, Technology, and Markets tabs
  static const String _newsApiKey = '6abcd2d821a549769dd110f14cb083ab';
  static const String _newsApiBaseUrl = 'https://newsapi.org/v2';

  // Get top business news using NewsAPI
  static Future<List<Map<String, dynamic>>> getTopBusinessNews() async {
    try {
      final response = await http.get(
        Uri.parse('$_newsApiBaseUrl/top-headlines?country=us&category=business&pageSize=30&apiKey=$_newsApiKey'),
      );

      print('Business news response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        try {
          final data = json.decode(response.body);
          if (data['articles'] != null) {
            final newsList = List<Map<String, dynamic>>.from(data['articles']);
            print('Business news count: ${newsList.length}');
            return newsList;
          }
        } catch (e) {
          print('Error parsing NewsAPI response: $e');
        }
      }
      return [];
    } catch (e) {
      print('Error fetching business news: $e');
      return [];
    }
  }

  // Get financial news with sentiment using MarketAux
  static Future<List<Map<String, dynamic>>> getFinancialNews() async {
    try {
      final response = await http.get(
        Uri.parse('$_marketAuxBaseUrl/news/sentiment?api_token=$_marketAuxApiKey&language=en&filter_entities=true&limit=30'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['data'] != null) {
          return List<Map<String, dynamic>>.from(data['data']);
        }
      }
      return [];
    } catch (e) {
      print('Error fetching financial news: $e');
      return [];
    }
  }

  // Get technology news using NewsAPI
  static Future<List<Map<String, dynamic>>> getTechnologyNews() async {
    try {
      final response = await http.get(
        Uri.parse('$_newsApiBaseUrl/top-headlines?country=us&category=technology&pageSize=30&apiKey=$_newsApiKey'),
      );

      print('Technology news response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        try {
          final data = json.decode(response.body);
          if (data['articles'] != null) {
            final newsList = List<Map<String, dynamic>>.from(data['articles']);
            print('Technology news count: ${newsList.length}');
            return newsList;
          }
        } catch (e) {
          print('Error parsing NewsAPI technology response: $e');
        }
      }
      return [];
    } catch (e) {
      print('Error fetching technology news: $e');
      return [];
    }
  }

  // Get market news using NewsAPI
  static Future<List<Map<String, dynamic>>> getMarketNews() async {
    try {
      final response = await http.get(
        Uri.parse('$_newsApiBaseUrl/everything?q=stock+market+trading+wall+street+economy&language=en&sortBy=publishedAt&pageSize=30&apiKey=$_newsApiKey'),
      );

      print('Market news response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        try {
          final data = json.decode(response.body);
          if (data['articles'] != null) {
            final newsList = List<Map<String, dynamic>>.from(data['articles']);
            print('Market news count: ${newsList.length}');
            return newsList;
          }
        } catch (e) {
          print('Error parsing NewsAPI market response: $e');
        }
      }
      return [];
    } catch (e) {
      print('Error fetching market news: $e');
      return [];
    }
  }

  // Get all news using MarketAux
  static Future<List<Map<String, dynamic>>> getBreakingNews() async {
    try {
      final response = await http.get(
        Uri.parse('$_marketAuxBaseUrl/news/all?api_token=$_marketAuxApiKey&language=en&filter_entities=true&limit=40'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['data'] != null) {
          return List<Map<String, dynamic>>.from(data['data']);
        }
      }
      return [];
    } catch (e) {
      print('Error fetching all news: $e');
      return [];
    }
  }

  // Get real-time financial headlines using NewsAPI
  static Future<List<Map<String, dynamic>>> getRealTimeFinancialNews() async {
    try {
      final response = await http.get(
        Uri.parse('$_newsApiBaseUrl/everything?q=finance%20financial%20banking%20investment%20stock%20market&language=en&sortBy=publishedAt&pageSize=30&apiKey=$_newsApiKey'),
      );

      print('Real-time financial news response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        try {
          final data = json.decode(response.body);
          if (data['articles'] != null) {
            final newsList = List<Map<String, dynamic>>.from(data['articles']);
            print('Real-time financial news count: ${newsList.length}');
            return newsList;
          }
        } catch (e) {
          print('Error parsing NewsAPI financial response: $e');
        }
      }
      return [];
    } catch (e) {
      print('Error fetching real-time financial news: $e');
      return [];
    }
  }

  // Search news using NewsAPI
  static Future<List<Map<String, dynamic>>> searchNews(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$_newsApiBaseUrl/everything?q=$query&language=en&sortBy=publishedAt&pageSize=20&apiKey=$_newsApiKey'),
      );

      if (response.statusCode == 200) {
        try {
          final data = json.decode(response.body);
          if (data['articles'] != null) {
            return List<Map<String, dynamic>>.from(data['articles']);
          }
        } catch (e) {
          print('Error parsing NewsAPI search response: $e');
        }
      }
      return [];
    } catch (e) {
      print('Error searching news: $e');
      return [];
    }
  }

  // Get news by category
  static Future<List<Map<String, dynamic>>> getNewsByCategory(String category) async {
    switch (category.toLowerCase()) {
      case 'business':
        return await getTopBusinessNews();
      case 'technology':
        return await getTechnologyNews();
      case 'finance':
        return await getRealTimeFinancialNews();
      case 'markets':
        return await getMarketNews();
      case 'all':
        return await getBreakingNews();
      default:
        return await getBreakingNews();
    }
  }
} 
