import 'package:flutter/material.dart';
import '../../utils/theme.dart';

class InvestmentPreferencesScreen extends StatefulWidget {
  const InvestmentPreferencesScreen({super.key});

  @override
  State<InvestmentPreferencesScreen> createState() => _InvestmentPreferencesScreenState();
}

class _InvestmentPreferencesScreenState extends State<InvestmentPreferencesScreen> {
  String _selectedRiskTolerance = 'Moderate';
  String _selectedInvestmentGoal = 'Growth';
  String _selectedTimeHorizon = '5-10 years';
  double _stockAllocation = 60.0;
  double _bondAllocation = 30.0;
  double _cashAllocation = 10.0;
  bool _enableNotifications = true;
  bool _enableAutoRebalancing = false;

  final List<String> _riskToleranceOptions = ['Conservative', 'Moderate', 'Aggressive'];
  final List<String> _investmentGoalOptions = ['Income', 'Growth', 'Balanced', 'Preservation'];
  final List<String> _timeHorizonOptions = ['1-3 years', '3-5 years', '5-10 years', '10+ years'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      appBar: AppBar(
        backgroundColor: AppTheme.darkBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Investment Preferences',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _savePreferences,
            child: const Text(
              'Save',
              style: TextStyle(
                color: AppTheme.primaryBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Risk Tolerance Section
            _buildSectionTitle('Risk Tolerance'),
            const SizedBox(height: 16),
            _buildSelectionCard(
              'Risk Level',
              _selectedRiskTolerance,
              Icons.trending_up,
              _riskToleranceOptions,
              (value) => setState(() => _selectedRiskTolerance = value),
            ),
            
            const SizedBox(height: 24),
            
            // Investment Goals Section
            _buildSectionTitle('Investment Goals'),
            const SizedBox(height: 16),
            _buildSelectionCard(
              'Primary Goal',
              _selectedInvestmentGoal,
              Icons.flag_outlined,
              _investmentGoalOptions,
              (value) => setState(() => _selectedInvestmentGoal = value),
            ),
            
            const SizedBox(height: 12),
            
            _buildSelectionCard(
              'Time Horizon',
              _selectedTimeHorizon,
              Icons.schedule_outlined,
              _timeHorizonOptions,
              (value) => setState(() => _selectedTimeHorizon = value),
            ),
            
            const SizedBox(height: 24),
            
            // Portfolio Allocation Section
            _buildSectionTitle('Portfolio Allocation'),
            const SizedBox(height: 16),
            _buildAllocationCard(),
            
            const SizedBox(height: 24),
            
            // Preferences Section
            _buildSectionTitle('Preferences'),
            const SizedBox(height: 16),
            _buildSwitchCard(
              'Price Alerts',
              'Get notified when stocks reach target prices',
              Icons.notifications_outlined,
              _enableNotifications,
              (value) => setState(() => _enableNotifications = value),
            ),
            
            const SizedBox(height: 12),
            
            _buildSwitchCard(
              'Auto Rebalancing',
              'Automatically rebalance portfolio monthly',
              Icons.auto_fix_high_outlined,
              _enableAutoRebalancing,
              (value) => setState(() => _enableAutoRebalancing = value),
            ),
            
            const SizedBox(height: 24),
            
            // Investment Strategy Card
            _buildStrategyCard(),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildSelectionCard(
    String title,
    String currentValue,
    IconData icon,
    List<String> options,
    Function(String) onChanged,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.cardBackground,
            AppTheme.cardBackground.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: AppTheme.primaryBlue,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        currentValue,
                        style: const TextStyle(
                          color: AppTheme.primaryBlue,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.textSecondary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.chevron_right,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...options.map((option) => _buildOptionTile(option, currentValue, onChanged)),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile(String option, String currentValue, Function(String) onChanged) {
    final isSelected = option == currentValue;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => onChanged(option),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: isSelected 
                ? AppTheme.primaryBlue.withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected 
                  ? AppTheme.primaryBlue.withValues(alpha: 0.3)
                  : Colors.transparent,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                color: isSelected ? AppTheme.primaryBlue : AppTheme.textSecondary,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                option,
                style: TextStyle(
                  color: isSelected ? AppTheme.primaryBlue : AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAllocationCard() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.cardBackground,
            AppTheme.cardBackground.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.pie_chart_outline,
                    color: AppTheme.primaryBlue,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Text(
                    'Asset Allocation',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Stocks Slider
            _buildAllocationSlider(
              'Stocks',
              _stockAllocation,
              Icons.trending_up,
              Colors.green,
              (value) => setState(() {
                _stockAllocation = value;
                _rebalanceAllocation();
              }),
            ),
            
            const SizedBox(height: 16),
            
            // Bonds Slider
            _buildAllocationSlider(
              'Bonds',
              _bondAllocation,
              Icons.security,
              Colors.blue,
              (value) => setState(() {
                _bondAllocation = value;
                _rebalanceAllocation();
              }),
            ),
            
            const SizedBox(height: 16),
            
            // Cash Slider
            _buildAllocationSlider(
              'Cash',
              _cashAllocation,
              Icons.account_balance_wallet,
              Colors.orange,
              (value) => setState(() {
                _cashAllocation = value;
                _rebalanceAllocation();
              }),
            ),
            
            const SizedBox(height: 20),
            
            // Total
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Allocation',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${(_stockAllocation + _bondAllocation + _cashAllocation).toStringAsFixed(1)}%',
                    style: TextStyle(
                      color: (_stockAllocation + _bondAllocation + _cashAllocation) == 100
                          ? Colors.green
                          : Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAllocationSlider(
    String label,
    double value,
    IconData icon,
    Color color,
    Function(double) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Text(
              '${value.toStringAsFixed(1)}%',
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: color,
            inactiveTrackColor: color.withValues(alpha: 0.3),
            thumbColor: color,
            overlayColor: color.withValues(alpha: 0.2),
            trackHeight: 4,
          ),
          child: Slider(
            value: value,
            min: 0,
            max: 100,
            divisions: 100,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchCard(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.cardBackground,
            AppTheme.cardBackground.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: AppTheme.primaryBlue,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: AppTheme.textSecondary.withValues(alpha: 0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: AppTheme.primaryBlue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStrategyCard() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryBlue.withValues(alpha: 0.1),
            AppTheme.primaryBlue.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.primaryBlue.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.lightbulb_outline,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Text(
                    'Recommended Strategy',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              _getStrategyRecommendation(),
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getStrategyRecommendation() {
    if (_selectedRiskTolerance == 'Conservative') {
      return 'Based on your conservative risk profile, we recommend focusing on bonds and dividend-paying stocks for stable income with lower volatility.';
    } else if (_selectedRiskTolerance == 'Aggressive') {
      return 'With your aggressive risk tolerance, consider growth stocks and emerging markets for higher potential returns, accepting higher volatility.';
    } else {
      return 'Your moderate risk tolerance suggests a balanced approach with a mix of growth and value stocks, complemented by some bonds for stability.';
    }
  }

  void _rebalanceAllocation() {
    // Simple rebalancing logic - in a real app, this would be more sophisticated
    final total = _stockAllocation + _bondAllocation + _cashAllocation;
    if (total != 100) {
      // Adjust the largest allocation to make total 100%
      if (_stockAllocation >= _bondAllocation && _stockAllocation >= _cashAllocation) {
        _stockAllocation = 100 - _bondAllocation - _cashAllocation;
      } else if (_bondAllocation >= _stockAllocation && _bondAllocation >= _cashAllocation) {
        _bondAllocation = 100 - _stockAllocation - _cashAllocation;
      } else {
        _cashAllocation = 100 - _stockAllocation - _bondAllocation;
      }
    }
  }

  void _savePreferences() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Investment preferences saved successfully!'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }
} 