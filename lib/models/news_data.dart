import 'package:flutter/material.dart';

class NewsData {
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String publishedAt;
  final String source;
  final String content;
  final double? sentimentScore;
  final List<String> entities;
  final String relevanceScore;

  NewsData({
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.source,
    required this.content,
    this.sentimentScore,
    required this.entities,
    required this.relevanceScore,
  }) {
    print('NewsData constructor called');
    print('Entities type: ${entities.runtimeType}');
    print('Entities value: $entities');
  }

  factory NewsData.fromApi(Map<String, dynamic> data) {
    try {
      print('fromApi called with keys: ${data.keys.toList()}');
      
      // Check if it's MarketAux format (has uuid field)
      if (data.containsKey('uuid')) {
        print('Using MarketAux format');
        return NewsData.fromMarketAux(data);
      } else {
        // Assume it's NewsAPI format
        print('Using NewsAPI format');
        return NewsData.fromNewsApi(data);
      }
    } catch (e) {
      print('Error in NewsData.fromApi: $e');
      print('Data keys: ${data.keys.toList()}');
      print('Data: $data');
      rethrow;
    }
  }

  factory NewsData.fromMarketAux(Map<String, dynamic> data) {
    try {
      return NewsData(
        title: data['title'] ?? '',
        description: data['description'] ?? '',
        url: data['url'] ?? '',
        urlToImage: data['image_url'] ?? '',
        publishedAt: data['published_at'] ?? '',
        source: data['source'] ?? 'Unknown Source',
        content: data['snippet'] ?? '', // MarketAux uses 'snippet' instead of 'content'
        sentimentScore: data['sentiment_score']?.toDouble(), // May be null in new format
        entities: [], // Temporarily disable entities parsing
        relevanceScore: data['relevance_score']?.toString() ?? '0',
      );
    } catch (e) {
      print('Error in NewsData.fromMarketAux: $e');
      print('MarketAux data keys: ${data.keys.toList()}');
      print('MarketAux data: $data');
      rethrow;
    }
  }

  factory NewsData.fromNewsApi(Map<String, dynamic> data) {
    return NewsData(
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      url: data['url'] ?? '',
      urlToImage: data['urlToImage'] ?? '',
      publishedAt: data['publishedAt'] ?? '',
      source: data['source']?['name'] ?? 'Unknown Source',
      content: data['content'] ?? '',
      sentimentScore: null, // NewsAPI doesn't provide sentiment
      entities: [], // NewsAPI doesn't provide entities
      relevanceScore: '0',
    );
  }

  String get formattedDate {
    if (publishedAt.isEmpty) return '';
    
    try {
      final date = DateTime.parse(publishedAt);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inMinutes < 1) {
        return 'Just now';
      } else if (difference.inMinutes < 60) {
        return '${difference.inMinutes} minutes ago';
      } else if (difference.inHours < 24) {
        return '${difference.inHours} hours ago';
      } else if (difference.inDays < 7) {
        return '${difference.inDays} days ago';
      } else {
        return '${date.day}/${date.month}/${date.year}';
      }
    } catch (e) {
      return '';
    }
  }

  String get shortDescription {
    if (description.length <= 100) return description;
    return '${description.substring(0, 100)}...';
  }

  String get cleanTitle {
    // Remove any HTML tags and special characters
    return title
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'");
  }

  String get cleanDescription {
    // Remove any HTML tags and special characters
    return description
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'");
  }

  String get sentimentLabel {
    if (sentimentScore == null) return '';
    if (sentimentScore! > 0.1) return 'Positive';
    if (sentimentScore! < -0.1) return 'Negative';
    return 'Neutral';
  }

  Color get sentimentColor {
    if (sentimentScore == null) return Colors.grey;
    if (sentimentScore! > 0.1) return Colors.green;
    if (sentimentScore! < -0.1) return Colors.red;
    return Colors.orange;
  }

  String get topEntities {
    try {
      print('topEntities getter called');
      print('Entities type: ${entities.runtimeType}');
      print('Entities value: $entities');
      
      if (entities.isEmpty) return '';
      return entities.take(3).join(', ');
    } catch (e) {
      print('Error in topEntities getter: $e');
      print('Entities type: ${entities.runtimeType}');
      print('Entities value: $entities');
      return '';
    }
  }


} 
