import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/news_data.dart';
import '../utils/theme.dart';

class NewsDetailPage extends StatelessWidget {
  final NewsData news;

  const NewsDetailPage({Key? key, required this.news}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      appBar: AppBar(
        backgroundColor: AppTheme.darkBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'News Detail',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Tooltip(
            message: 'Open in Browser',
            child: Container(
              margin: EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                                 color: AppTheme.primaryBlue.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
                             child: IconButton(
                 icon: Icon(Icons.open_in_new, color: AppTheme.primaryBlue),
                 onPressed: () => _openOriginalArticle(context),
                 tooltip: 'Open in Browser',
               ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // News Image
            if (news.urlToImage.isNotEmpty)
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    news.urlToImage,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[800],
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.grey[600],
                          size: 50,
                        ),
                      );
                    },
                  ),
                ),
              ),
            
            SizedBox(height: 16),
            
            // Source and Date
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                     decoration: BoxDecoration(
                     color: AppTheme.primaryBlue,
                     borderRadius: BorderRadius.circular(20),
                   ),
                  child: Text(
                    news.source,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  news.formattedDate,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            // Title
            Text(
              news.cleanTitle,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
            
            SizedBox(height: 16),
            
            // Sentiment (if available)
            if (news.sentimentScore != null) ...[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: news.sentimentColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: news.sentimentColor),
                ),
                child: Text(
                  'Sentiment: ${news.sentimentLabel}',
                  style: TextStyle(
                    color: news.sentimentColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 16),
            ],
            
            // Article Content
            Text(
              'Article',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              news.cleanDescription,
              style: TextStyle(
                color: Colors.grey[300],
                fontSize: 16,
                height: 1.5,
              ),
            ),
            
            // Additional content if available and different from description
            if (news.content.isNotEmpty && news.content != news.description) ...[
              SizedBox(height: 16),
              Text(
                news.content,
                style: TextStyle(
                  color: Colors.grey[300],
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ],
            
            SizedBox(height: 24),
            
            // Source link info
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.cardBackground,
                borderRadius: BorderRadius.circular(12),
                                 border: Border.all(color: AppTheme.primaryBlue.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppTheme.primaryBlue,
                    size: 20,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'This is a summary of the article. Tap the browser icon in the top right to read the full article on the original website.',
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Future<void> _openOriginalArticle(BuildContext context) async {
    if (news.url.isNotEmpty) {
      try {
        final uri = Uri.parse(news.url);
        print('Attempting to open URL: $uri');
        
        if (await canLaunchUrl(uri)) {
          print('Can launch URL, opening...');
          final result = await launchUrl(
            uri, 
            mode: LaunchMode.externalApplication,
          );
          print('Launch result: $result');
          
          if (!result) {
            // Fallback to in-app browser if external fails
            await launchUrl(uri, mode: LaunchMode.inAppWebView);
          }
        } else {
          print('Cannot launch URL: $uri');
          // Show a snackbar to inform the user
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Cannot open this URL: ${news.url}'),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 3),
            ),
          );
        }
      } catch (e) {
        print('Error opening article: $e');
        // Show a snackbar to inform the user
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error opening article: $e'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } else {
      print('No URL available');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No URL available for this article'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }
} 
