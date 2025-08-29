# 🚀 Finnova - Financial Technology Mobile Application

A comprehensive Flutter-based financial technology mobile application with real-time stock market data, portfolio management, and financial tools.

## ✨ Features

### 🔐 Authentication
57- **User Authentication**: Secure login/signup with Firebase
- **Password Reset**: Email-based password recovery
- **Session Management**: Automatic login state persistence

### 📈 Stock Market Data (Alpha Vantage Integration)
- **Real-time Stock Quotes**: Live prices for major stocks (AAPL, GOOGL, MSFT, TSLA, AMZN, META)
- **Stock Search**: Search for any stock symbol with real-time results
- **Stock Details**: Comprehensive stock information including price, change, volume, and previous close
- **Market Overview**: Horizontal scrolling cards with live market data
- **Pull-to-Refresh**: Update market data with swipe gesture

### 💼 Portfolio Management
- **Portfolio Summary**: Total value and daily change tracking
- **Asset Distribution**: Visual representation of portfolio allocation
- **Stock Holdings**: Individual stock performance tracking
- **Total Returns**: Profit/loss calculations

### 📰 Financial News
- **Categorized News**: Business, Technology, and Market news
- **Latest Updates**: Real-time financial news feed
- **News Categories**: Tabbed interface for different news types

### 🧮 Financial Calculators
- **SIP Calculator**: Systematic Investment Plan calculations
- **EMI Calculator**: Equated Monthly Installment calculations
- **Compound Interest**: Investment growth projections
- **Real-time Results**: Instant calculations with detailed breakdowns

### 👤 User Profile
- **Profile Management**: User information and settings
- **Quick Stats**: Portfolio performance overview
- **Settings Menu**: App configuration options
- **Logout**: Secure session termination

## 🛠 Technical Stack

### Frontend
- **Flutter**: Cross-platform mobile development framework
- **Dart**: Programming language
- **Material Design**: UI/UX framework

### Backend & Services
- **Firebase Authentication**: User management
- **Firebase Firestore**: Database (planned for future features)
- **Alpha Vantage API**: Real-time stock market data
- **HTTP/Dio**: API communication

### State Management
- **Provider**: State management solution
- **ChangeNotifier**: Reactive state updates

### UI/UX
- **Google Fonts**: Typography (Manrope)
- **FL Chart**: Data visualization (planned)
- **Font Awesome**: Additional icons
- **Dark Theme**: Modern dark UI design

## 📱 Screenshots

### Main Features
- **Login/Signup**: Secure authentication interface
- **Home Screen**: Market overview with real-time data
- **Portfolio**: Investment tracking and analytics
- **News**: Financial news and updates
- **Calculators**: Financial planning tools
- **Profile**: User settings and information

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Android Studio / VS Code
- Android Emulator or Physical Device
- Firebase Project
- Alpha Vantage API Key

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd finnova
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a Firebase project
   - Download `google-services.json`
   - Place it in `android/app/`
   - Enable Email/Password authentication

4. **Configure Alpha Vantage API**
   - Sign up at [Alpha Vantage](https://www.alphavantage.co/)
   - Get your API key
   - Update the API key in `lib/services/stock_service.dart`

5. **Run the application**
   ```bash
   flutter run
   ```

## 📊 API Integration

### Alpha Vantage API
The app uses Alpha Vantage API for real-time stock market data:

- **API Key**: `HYQZCDDHVF20VS8X`
- **Base URL**: `https://www.alphavantage.co/query`
- **Endpoints Used**:
  - `GLOBAL_QUOTE`: Real-time stock quotes
  - `SYMBOL_SEARCH`: Stock symbol search
  - `OVERVIEW`: Company information
  - `TIME_SERIES_INTRADAY`: Intraday price data

### Rate Limits
- **Free Tier**: 25 API calls per day
- **Implementation**: Built-in delays to respect rate limits
- **Error Handling**: Graceful fallbacks for API failures

## 🎨 UI/UX Design

### Theme
- **Primary Color**: Green (#53D22C)
- **Background**: Dark (#0A0A0A)
- **Cards**: Dark gray (#1F251D)
- **Text**: White and gray variations
- **Font**: Manrope (Google Fonts)

### Design Principles
- **Dark Theme**: Modern, eye-friendly interface
- **Card-based Layout**: Clean, organized information display
- **Responsive Design**: Adapts to different screen sizes
- **Intuitive Navigation**: Bottom navigation with clear icons

## 🔧 Configuration

### Firebase Setup
1. Create Firebase project
2. Enable Authentication (Email/Password)
3. Download `google-services.json`
4. Place in `android/app/` directory

### Alpha Vantage Setup
1. Sign up at Alpha Vantage
2. Get API key
3. Update `_apiKey` in `StockService`

### Android Configuration
- **Minimum SDK**: 21
- **Target SDK**: 34
- **Compile SDK**: 34
- **Java Version**: 17
- **NDK Version**: 27.0.12077973

## 📁 Project Structure

```
finnova/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── models/                   # Data models
│   │   └── stock_data.dart       # Stock data models
│   ├── screens/                  # UI screens
│   │   ├── login_screen.dart     # Authentication
│   │   ├── home_screen.dart      # Main navigation
│   │   └── tabs/                 # Tab screens
│   ├── services/                 # Business logic
│   │   ├── auth_service.dart     # Firebase auth
│   │   └── stock_service.dart    # Alpha Vantage API
│   └── utils/                    # Utilities
│       └── theme.dart            # App theme
├── android/                      # Android configuration
└── assets/                       # App assets
```

## 🚧 Future Enhancements

### Planned Features
- **Real-time Charts**: Price charts using FL Chart
- **Watchlist**: Custom stock watchlists
- **Push Notifications**: Price alerts
- **Portfolio Analytics**: Advanced performance metrics
- **Social Features**: Share portfolio performance
- **Offline Support**: Cached data for offline viewing
- **Multi-language**: Internationalization support

### API Enhancements
- **News API**: Real financial news integration
- **Crypto Data**: Cryptocurrency prices
- **Forex Data**: Currency exchange rates
- **Economic Indicators**: Market indicators

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- **Alpha Vantage**: For providing free stock market data
- **Firebase**: For authentication and backend services
- **Flutter Team**: For the amazing framework
- **Material Design**: For design guidelines

## 📞 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

---

**Built with ❤️ using Flutter and Firebase**