import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/transaction_model.dart';
import '../../models/service_transaction_model.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/rating_stars.dart';
import '../../widgets/custom_button.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({Key? key}) : super(key: key);

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Transaction',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPetSuppliesTab(),
                _buildDayCareTab(),
                _buildConsultationTab(),
                _buildAppointmentTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        labelPadding: const EdgeInsets.symmetric(horizontal: 8),
        labelColor: Colors.white,
        unselectedLabelColor: AppColors.textSecondary,
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        indicator: BoxDecoration(
          color: const Color(0xFFFF8C42), // Orange color like in the image
          borderRadius: BorderRadius.circular(20),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        overlayColor: MaterialStateProperty.all(Colors.transparent),
        splashFactory: NoSplash.splashFactory,
        tabs: [
          _buildSimpleTab('Pet Supplies'),
          _buildSimpleTab('Day Care'),
          _buildSimpleTab('Consultation'),
          _buildSimpleTab('Appointment'),
        ],
      ),
    );
  }

  Widget _buildSimpleTab(String text) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Text(text),
      ),
    );
  }

  Widget _buildPetSuppliesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sampleTransactions.length,
      itemBuilder: (context, index) {
        final transaction = sampleTransactions[index];
        return _buildProductTransactionCard(transaction);
      },
    );
  }

  Widget _buildDayCareTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sampleDaycareTransactions.length,
      itemBuilder: (context, index) {
        final transaction = sampleDaycareTransactions[index];
        return _buildServiceTransactionCard(transaction);
      },
    );
  }

  Widget _buildConsultationTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sampleConsultationTransactions.length,
      itemBuilder: (context, index) {
        final transaction = sampleConsultationTransactions[index];
        return _buildServiceTransactionCard(transaction);
      },
    );
  }

  Widget _buildAppointmentTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sampleAppointmentTransactions.length,
      itemBuilder: (context, index) {
        final transaction = sampleAppointmentTransactions[index];
        return _buildServiceTransactionCard(transaction);
      },
    );
  }

  Widget _buildProductTransactionCard(Transaction transaction) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    transaction.imageUrl,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 80,
                        height: 80,
                        color: AppColors.lightGrey,
                        child: const Icon(
                          Icons.pets,
                          size: 32,
                          color: AppColors.textSecondary,
                        ),
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        width: 80,
                        height: 80,
                        color: AppColors.lightGrey,
                        child: const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.productName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Qty: ${transaction.quantity} • Size: ${transaction.size} • Variant: ${transaction.variant}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    StatusBadge(
                      status: _mapTransactionStatus(transaction.status),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Transaction',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${transaction.totalAmount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              CustomButton(
                text: transaction.actionButtonText,
                onPressed: () {},
                width: 120,
                height: 40,
                borderRadius: 20,
              ),
            ],
          ),
          if (transaction.rating != null) ...[
            const SizedBox(height: 12),
            RatingStars(rating: transaction.rating!.toDouble(), size: 20),
          ],
        ],
      ),
    );
  }

  Widget _buildServiceTransactionCard(ServiceTransaction transaction) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    transaction.imageUrl,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 80,
                        height: 80,
                        color: AppColors.lightGrey,
                        child: Icon(
                          transaction.serviceType == 'daycare'
                              ? Icons.home_work_outlined
                              : Icons.medical_services_outlined,
                          size: 32,
                          color: AppColors.textSecondary,
                        ),
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        width: 80,
                        height: 80,
                        color: AppColors.lightGrey,
                        child: const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.serviceName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      transaction.packageName,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    StatusBadge(
                      status: _mapServiceStatus(transaction.status),
                    ),
                  ],
                ),
              ),
              PopupMenuButton(
                icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'details',
                    child: Text('View Details'),
                  ),
                  const PopupMenuItem(
                    value: 'cancel',
                    child: Text('Cancel'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Transaction',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${transaction.totalAmount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              CustomButton(
                text: transaction.actionButtonText,
                onPressed: () {},
                width: 140,
                height: 40,
                borderRadius: 20,
              ),
            ],
          ),
          if (transaction.rating != null) ...[
            const SizedBox(height: 12),
            RatingStars(rating: transaction.rating!.toDouble(), size: 20),
          ],
        ],
      ),
    );
  }

  StatusType _mapTransactionStatus(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.waitingForPayment:
        return StatusType.waiting;
      case TransactionStatus.shipped:
        return StatusType.shipped;
      case TransactionStatus.delivered:
        return StatusType.delivered;
    }
  }

  StatusType _mapServiceStatus(ServiceStatus status) {
    switch (status) {
      case ServiceStatus.waitingForPayment:
        return StatusType.waiting;
      case ServiceStatus.ongoing:
        return StatusType.ongoing;
      case ServiceStatus.done:
        return StatusType.done;
      case ServiceStatus.booked:
        return StatusType.booked;
    }
  }
}
