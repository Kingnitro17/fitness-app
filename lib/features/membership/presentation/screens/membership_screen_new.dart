import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:confetti/confetti.dart';
import 'dart:async';

import '../../../core/theme/design_tokens.dart';
import '../../../shared/animations/glassmorphism_widgets.dart';

/// Membership Data Models
enum MembershipTier {
  free,
  basic,
  premium,
  elite;

  String get displayName {
    switch (this) {
      case MembershipTier.free:
        return 'Free';
      case MembershipTier.basic:
        return 'Basic';
      case MembershipTier.premium:
        return 'Premium';
      case MembershipTier.elite:
        return 'Elite';
    }
  }

  double get monthlyPrice {
    switch (this) {
      case MembershipTier.free:
        return 0.0;
      case MembershipTier.basic:
        return 9.99;
      case MembershipTier.premium:
        return 19.99;
      case MembershipTier.elite:
        return 29.99;
    }
  }

  double get yearlyPrice => monthlyPrice * 12 * 0.8; // 20% discount

  List<String> get features {
    switch (this) {
      case MembershipTier.free:
        return [
          'Basic workout tracking',
          'Limited video library (10 videos)',
          'Community forum access',
          'Weekly progress reports',
        ];
      case MembershipTier.basic:
        return [
          'Full workout library',
          'Progress tracking & analytics',
          'Basic nutrition guide',
          'Email support',
          'Mobile app access',
        ];
      case MembershipTier.premium:
        return [
          'Everything in Basic',
          'AI personal trainer',
          'Custom meal plans',
          'Live online classes',
          'Priority class booking',
          'Progress photos storage',
        ];
      case MembershipTier.elite:
        return [
          'Everything in Premium',
          '1-on-1 personal training (2x/month)',
          'Nutritionist consultations',
          'Exclusive masterclasses',
          '24/7 priority support',
          'Guest passes (2/month)',
          'Merchandise discounts',
        ];
    }
  }

  Color get accentColor {
    switch (this) {
      case MembershipTier.free:
        return AppColors.textSecondaryDark;
      case MembershipTier.basic:
        return AppColors.primaryStart;
      case MembershipTier.premium:
        return AppColors.warning;
      case MembershipTier.elite:
        return AppColors.accent;
    }
  }

  String get badgeAsset {
    switch (this) {
      case MembershipTier.free:
        return 'assets/badges/free.json';
      case MembershipTier.basic:
        return 'assets/badges/basic.json';
      case MembershipTier.premium:
        return 'assets/badges/premium.json';
      case MembershipTier.elite:
        return 'assets/badges/elite.json';
    }
  }
}

class Membership {
  final String id;
  final MembershipTier tier;
  final DateTime startDate;
  final DateTime endDate;
  final bool isAutoRenew;
  final String? paymentMethod;
  final List<PaymentHistory> paymentHistory;

  Membership({
    required this.id,
    required this.tier,
    required this.startDate,
    required this.endDate,
    this.isAutoRenew = true,
    this.paymentMethod,
    this.paymentHistory = const [],
  });

  int get daysRemaining {
    final now = DateTime.now();
    if (endDate.isBefore(now)) return 0;
    return endDate.difference(now).inDays;
  }

  bool get isExpired => daysRemaining <= 0;
  bool get isExpiringSoon => daysRemaining <= 7 && daysRemaining > 0;

  double get totalSpent {
    return paymentHistory.fold(0, (sum, payment) => sum + payment.amount);
  }
}

class PaymentHistory {
  final String id;
  final DateTime date;
  final double amount;
  final String description;
  final PaymentStatus status;

  PaymentHistory({
    required this.id,
    required this.date,
    required this.amount,
    required this.description,
    this.status = PaymentStatus.completed,
  });
}

enum PaymentStatus {
  pending,
  completed,
  failed,
  refunded,
}

/// Providers
final membershipServiceProvider = Provider<MembershipService>((ref) => MembershipService());

final currentMembershipProvider = StreamProvider<Membership?>((ref) {
  final service = ref.watch(membershipServiceProvider);
  return service.getCurrentMembership();
});

final selectedTierProvider = StateProvider<MembershipTier>((ref) => MembershipTier.free);
final billingCycleProvider = StateProvider<bool>((ref) => true); // true = yearly

/// Membership Service
class MembershipService {
  Membership? _currentMembership;

  Stream<Membership?> getCurrentMembership() async* {
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Mock current membership - Premium tier
    _currentMembership = Membership(
      id: 'mem_123',
      tier: MembershipTier.premium,
      startDate: DateTime.now().subtract(const Duration(days: 45)),
      endDate: DateTime.now().add(const Duration(days: 20)),
      isAutoRenew: true,
      paymentMethod: '**** 4242',
      paymentHistory: [
        PaymentHistory(
          id: 'pay_1',
          date: DateTime.now().subtract(const Duration(days: 45)),
          amount: 191.88,
          description: 'Premium Annual Plan',
        ),
      ],
    );
    
    yield _currentMembership;
  }

  Future<bool> upgradeMembership(MembershipTier tier, bool isYearly) async {
    await Future.delayed(const Duration(seconds: 2));
    
    // Mock upgrade success
    _currentMembership = Membership(
      id: 'mem_${DateTime.now().millisecondsSinceEpoch}',
      tier: tier,
      startDate: DateTime.now(),
      endDate: DateTime.now().add(isYearly ? const Duration(days: 365) : const Duration(days: 30)),
      isAutoRenew: true,
      paymentMethod: '**** 4242',
      paymentHistory: [
        ...?_currentMembership?.paymentHistory,
        PaymentHistory(
          id: 'pay_${DateTime.now().millisecondsSinceEpoch}',
          date: DateTime.now(),
          amount: isYearly ? tier.yearlyPrice : tier.monthlyPrice,
          description: '${tier.displayName} ${isYearly ? 'Annual' : 'Monthly'} Plan',
        ),
      ],
    );
    
    return true;
  }

  Future<bool> cancelMembership() async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (_currentMembership != null) {
      _currentMembership = Membership(
        id: _currentMembership!.id,
        tier: _currentMembership!.tier,
        startDate: _currentMembership!.startDate,
        endDate: _currentMembership!.endDate,
        isAutoRenew: false,
        paymentMethod: _currentMembership!.paymentMethod,
        paymentHistory: _currentMembership!.paymentHistory,
      );
    }
    return true;
  }

  Future<bool> updateAutoRenew(bool value) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (_currentMembership != null) {
      _currentMembership = Membership(
        id: _currentMembership!.id,
        tier: _currentMembership!.tier,
        startDate: _currentMembership!.startDate,
        endDate: _currentMembership!.endDate,
        isAutoRenew: value,
        paymentMethod: _currentMembership!.paymentMethod,
        paymentHistory: _currentMembership!.paymentHistory,
      );
    }
    return true;
  }
}

/// Membership Screen
class MembershipScreen extends ConsumerStatefulWidget {
  const MembershipScreen({super.key});

  @override
  ConsumerState<MembershipScreen> createState() => _MembershipScreenState();
}

class _MembershipScreenState extends ConsumerState<MembershipScreen>
    with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _pageController;
  late AnimationController _counterController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _pageController = AnimationController(
      duration: AppAnimations.slow,
      vsync: this,
    );
    _counterController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _pageController.forward();
    _counterController.forward();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _pageController.dispose();
    _counterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final membershipAsync = ref.watch(currentMembershipProvider);
    final selectedTier = ref.watch(selectedTierProvider);
    final isYearly = ref.watch(billingCycleProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        Scaffold(
          backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
          body: SafeArea(
            child: membershipAsync.when(
              data: (membership) => _buildContent(
                membership, 
                selectedTier, 
                isYearly, 
                isDark,
              ),
              loading: () => _buildLoadingState(isDark),
              error: (error, stack) => _buildErrorState(error, isDark),
            ),
          ),
        ),
        
        // Confetti overlay
        Align(
          alignment: Alignment.topCenter,
          child: ConfettiWidget(
            confettiController: _confettiController,
            blastDirection: 3.14 / 2,
            maxBlastForce: 5,
            minBlastForce: 2,
            emissionFrequency: 0.05,
            numberOfParticles: 50,
            gravity: 0.2,
            colors: const [
              AppColors.primaryStart,
              AppColors.primaryEnd,
              AppColors.accent,
              AppColors.success,
              AppColors.warning,
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContent(
    Membership? membership,
    MembershipTier selectedTier,
    bool isYearly,
    bool isDark,
  ) {
    return CustomScrollView(
      slivers: [
        // Current Membership Card
        if (membership != null)
          SliverToBoxAdapter(
            child: _buildCurrentMembershipCard(membership, isDark),
          ),
        
        // Billing Cycle Toggle
        SliverToBoxAdapter(
          child: _buildBillingToggle(isYearly, isDark),
        ),
        
        // Tier Selection
        SliverToBoxAdapter(
          child: _buildTierSelector(selectedTier, isYearly, isDark),
        ),
        
        // Plan Details
        SliverToBoxAdapter(
          child: _buildPlanDetails(selectedTier, isDark),
        ),
        
        // Payment History
        if (membership != null && membership.paymentHistory.isNotEmpty)
          SliverToBoxAdapter(
            child: _buildPaymentHistory(membership, isDark),
          ),
        
        // Bottom padding
        const SliverToBoxAdapter(
          child: SizedBox(height: AppSpacing.xxl),
        ),
      ],
    );
  }

  Widget _buildCurrentMembershipCard(Membership membership, bool isDark) {
    final tier = membership.tier;
    final daysRemaining = membership.daysRemaining;
    
    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -0.3),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: _pageController,
            curve: Curves.easeOut,
          )),
          child: FadeTransition(
            opacity: _pageController,
            child: GlassmorphismCard(
              margin: const EdgeInsets.all(AppSpacing.md),
              intense: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tier Badge
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(AppRadius.circular),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star,
                              color: Colors.white,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${tier.displayName} Member',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      if (membership.isExpiringSoon)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(AppRadius.small),
                          ),
                          child: Text(
                            'Expiring Soon',
                            style: GoogleFonts.inter(
                              color: AppColors.accent,
                              fontWeight: FontWeight.w600,
                              fontSize: 11,
                            ),
                          ),
                        ),
                    ],
                  ),
                  
                  const SizedBox(height: AppSpacing.md),
                  
                  // Days Counter
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AnimatedCounter(
                        value: daysRemaining,
                        style: GoogleFonts.poppins(
                          fontSize: 48,
                          fontWeight: FontWeight.w800,
                          color: tier.accentColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          'days left',
                          style: GoogleFonts.inter(
                            fontSize: AppTypography.bodyLarge,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppSpacing.sm),
                  
                  // Progress Bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: membership.isExpired ? 0 : (daysRemaining / 365).clamp(0.0, 1.0),
                      backgroundColor: isDark ? AppColors.darkElevated : AppColors.lightElevated,
                      valueColor: AlwaysStoppedAnimation<Color>(tier.accentColor),
                      minHeight: 8,
                    ),
                  ),
                  
                  const SizedBox(height: AppSpacing.md),
                  
                  // Auto-renew toggle
                  Row(
                    children: [
                      Icon(
                        membership.isAutoRenew 
                          ? Icons.autorenew 
                          : Icons.autorenew_outlined,
                        size: 20,
                        color: membership.isAutoRenew 
                          ? AppColors.success 
                          : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        membership.isAutoRenew 
                          ? 'Auto-renew enabled' 
                          : 'Auto-renew disabled',
                        style: GoogleFonts.inter(
                          fontSize: AppTypography.bodyMedium,
                          color: membership.isAutoRenew 
                            ? AppColors.success 
                            : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                        ),
                      ),
                      const Spacer(),
                      Switch(
                        value: membership.isAutoRenew,
                        onChanged: (value) => _updateAutoRenew(value),
                        activeColor: AppColors.success,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBillingToggle(bool isYearly, bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkElevated : AppColors.lightElevated,
        borderRadius: BorderRadius.circular(AppRadius.medium),
      ),
      child: Row(
        children: [
          Expanded(
            child: ScaleButton(
              onTap: () => ref.read(billingCycleProvider.notifier).state = false,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  gradient: !isYearly ? AppColors.primaryGradient : null,
                  borderRadius: BorderRadius.circular(AppRadius.small),
                ),
                child: Text(
                  'Monthly',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: !isYearly ? Colors.white : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ScaleButton(
              onTap: () => ref.read(billingCycleProvider.notifier).state = true,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  gradient: isYearly ? AppColors.primaryGradient : null,
                  borderRadius: BorderRadius.circular(AppRadius.small),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Yearly',
                      style: GoogleFonts.inter(
                        color: isYearly ? Colors.white : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: isYearly ? Colors.white.withOpacity(0.2) : AppColors.success.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(AppRadius.small),
                      ),
                      child: Text(
                        'SAVE 20%',
                        style: GoogleFonts.inter(
                          color: isYearly ? Colors.white : AppColors.success,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTierSelector(MembershipTier selectedTier, bool isYearly, bool isDark) {
    return Container(
      height: 320,
      margin: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: PageView.builder(
        controller: PageController(
          viewportFraction: 0.85,
          initialPage: MembershipTier.values.indexOf(selectedTier),
        ),
        onPageChanged: (index) {
          ref.read(selectedTierProvider.notifier).state = MembershipTier.values[index];
        },
        itemCount: MembershipTier.values.length,
        itemBuilder: (context, index) {
          final tier = MembershipTier.values[index];
          final isSelected = tier == selectedTier;
          final price = isYearly ? tier.yearlyPrice : tier.monthlyPrice;
          
          return AnimatedContainer(
            duration: AppAnimations.normal,
            margin: EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: isSelected ? 0 : AppSpacing.md,
            ),
            child: GlassmorphismCard(
              intense: isSelected,
              borderColor: isSelected ? tier.accentColor : null,
              borderWidth: isSelected ? 2 : 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tier Header
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: tier == MembershipTier.free 
                            ? null 
                            : AppColors.primaryGradient,
                          color: tier == MembershipTier.free 
                            ? (isDark ? AppColors.darkElevated : AppColors.lightElevated)
                            : null,
                          borderRadius: BorderRadius.circular(AppRadius.medium),
                        ),
                        child: Icon(
                          _getTierIcon(tier),
                          color: tier == MembershipTier.free 
                            ? (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight)
                            : Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tier.displayName,
                              style: GoogleFonts.poppins(
                                fontSize: AppTypography.titleMedium,
                                fontWeight: AppTypography.weightBold,
                                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                              ),
                            ),
                            if (tier == MembershipTier.premium)
                              Container(
                                margin: const EdgeInsets.only(top: 4),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(AppRadius.small),
                                ),
                                child: Text(
                                  'MOST POPULAR',
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppSpacing.md),
                  
                  // Price
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '\$',
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: tier.accentColor,
                        ),
                      ),
                      Text(
                        price.toStringAsFixed(price == price.toInt() ? 0 : 2),
                        style: GoogleFonts.poppins(
                          fontSize: 48,
                          fontWeight: FontWeight.w800,
                          color: tier.accentColor,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    isYearly ? '/year' : '/month',
                    style: GoogleFonts.inter(
                      fontSize: AppTypography.bodyMedium,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                  
                  if (isYearly && tier != MembershipTier.free) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '\$${tier.monthlyPrice.toStringAsFixed(2)} billed monthly',
                      style: GoogleFonts.inter(
                        fontSize: AppTypography.bodySmall,
                        color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                  
                  const Spacer(),
                  
                  // Select Button
                  ScaleButton(
                    onTap: () => _selectTier(tier),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                      decoration: BoxDecoration(
                        gradient: isSelected 
                          ? AppColors.primaryGradient 
                          : null,
                        color: isSelected 
                          ? null 
                          : tier.accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppRadius.medium),
                        border: Border.all(
                          color: isSelected ? Colors.transparent : tier.accentColor,
                        ),
                      ),
                      child: Text(
                        isSelected ? 'Selected' : 'Select Plan',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: isSelected ? Colors.white : tier.accentColor,
                          fontSize: AppTypography.bodyLarge,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getTierIcon(MembershipTier tier) {
    switch (tier) {
      case MembershipTier.free:
        return Icons.fitness_center_outlined;
      case MembershipTier.basic:
        return Icons.fitness_center;
      case MembershipTier.premium:
        return Icons.star;
      case MembershipTier.elite:
        return Icons.diamond;
    }
  }

  Widget _buildPlanDetails(MembershipTier tier, bool isDark) {
    return GlassmorphismCard(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What\'s Included',
            style: GoogleFonts.poppins(
              fontSize: AppTypography.titleSmall,
              fontWeight: AppTypography.weightSemiBold,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...tier.features.map((feature) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle,
                  color: AppColors.success,
                  size: 20,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    feature,
                    style: GoogleFonts.inter(
                      fontSize: AppTypography.bodyMedium,
                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          )).toList(),
        ],
      ),
    );
  }

  Widget _buildPaymentHistory(Membership membership, bool isDark) {
    return GlassmorphismCard(
      margin: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Payment History',
                style: GoogleFonts.poppins(
                  fontSize: AppTypography.titleSmall,
                  fontWeight: AppTypography.weightSemiBold,
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                ),
              ),
              Text(
                'Total: \$${membership.totalSpent.toStringAsFixed(2)}',
                style: GoogleFonts.inter(
                  fontSize: AppTypography.bodyMedium,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryStart,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ...membership.paymentHistory.reversed.take(5).map((payment) => Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkElevated : AppColors.lightElevated,
              borderRadius: BorderRadius.circular(AppRadius.small),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(AppRadius.small),
                  ),
                  child: const Icon(
                    Icons.check,
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        payment.description,
                        style: GoogleFonts.inter(
                          fontSize: AppTypography.bodyMedium,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                        ),
                      ),
                      Text(
                        '${payment.date.day}/${payment.date.month}/${payment.date.year}',
                        style: GoogleFonts.inter(
                          fontSize: AppTypography.bodySmall,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '\$${payment.amount.toStringAsFixed(2)}',
                  style: GoogleFonts.inter(
                    fontSize: AppTypography.bodyLarge,
                    fontWeight: FontWeight.w700,
                    color: AppColors.success,
                  ),
                ),
              ],
            ),
          )).toList(),
        ],
      ),
    );
  }

  Widget _buildLoadingState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: AppColors.primaryStart),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Loading membership...',
            style: GoogleFonts.inter(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(Object error, bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 48,
            color: AppColors.accent,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Failed to load membership',
            style: GoogleFonts.inter(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  void _selectTier(MembershipTier tier) {
    ref.read(selectedTierProvider.notifier).state = tier;
  }

  void _updateAutoRenew(bool value) async {
    final service = ref.read(membershipServiceProvider);
    await service.updateAutoRenew(value);
    ref.refresh(currentMembershipProvider);
  }
}
