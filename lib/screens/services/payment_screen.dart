import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/app_colors.dart';
import '../../models/service_model.dart';
import '../../models/pet_model.dart';
import 'booking_confirmation_screen.dart';

class PaymentScreen extends StatefulWidget {
  final ServiceModel service;
  final ServicePackage selectedPackage;
  final Pet selectedPet;
  final DateTime startDate;
  final DateTime endDate;
  final TimeOfDay dropOffTime;
  final TimeOfDay pickUpTime;
  
  const PaymentScreen({
    Key? key,
    required this.service,
    required this.selectedPackage,
    required this.selectedPet,
    required this.startDate,
    required this.endDate,
    required this.dropOffTime,
    required this.pickUpTime,
  }) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedPaymentMethod = 'mastercard';
  
  double get subtotal => widget.selectedPackage.price;
  double get insurance => 1.00;
  double get serviceFee => 3.00;
  double get total => subtotal + insurance + serviceFee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Payment Method',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Payment Methods
            _buildPaymentMethodCard(
              'mastercard',
              'Mastercard',
              'https://upload.wikimedia.org/wikipedia/commons/2/2a/Mastercard-logo.svg',
              Colors.red,
            ),
            const SizedBox(height: 12),
            _buildPaymentMethodCard(
              'paypal',
              'Paypal',
              'https://upload.wikimedia.org/wikipedia/commons/b/b5/PayPal.svg',
              Colors.blue,
            ),
            const SizedBox(height: 32),
            
            // Payment Summary
            Text(
              'Payment Summary',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            
            _buildSummaryRow('Total', '\$${subtotal.toStringAsFixed(2)}'),
            const SizedBox(height: 12),
            _buildSummaryRow('Insurance', '\$${insurance.toStringAsFixed(2)}'),
            const SizedBox(height: 12),
            _buildSummaryRow('Service Fee', '\$${serviceFee.toStringAsFixed(2)}'),
            const SizedBox(height: 16),
            
            Container(
              height: 1,
              color: AppColors.border,
            ),
            const SizedBox(height: 16),
            
            _buildSummaryRow(
              'Total Payment',
              '\$${total.toStringAsFixed(2)}',
              isTotal: true,
            ),
            
            const SizedBox(height: 100), // Space for bottom button
          ],
        ),
      ),
      
      // Bottom Pay Now Button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            // Simulate payment processing
            _processPayment();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 0,
          ),
          child: Text(
            'Pay Now',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentMethodCard(String id, String name, String iconUrl, Color color) {
    final isSelected = selectedPaymentMethod == id;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPaymentMethod = id;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.lightOrange : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                id == 'mastercard' ? Icons.credit_card : Icons.payment,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                name,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                  width: 2,
                ),
                color: isSelected ? AppColors.primary : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w400,
            color: isTotal ? Colors.black : AppColors.textSecondary,
          ),
        ),
        Text(
          amount,
          style: GoogleFonts.inter(
            fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w400,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  void _processPayment() {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    // Simulate payment processing delay
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // Close loading dialog
      
      // Navigate to confirmation screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BookingConfirmationScreen(
            service: widget.service,
            selectedPackage: widget.selectedPackage,
            selectedPet: widget.selectedPet,
            startDate: widget.startDate,
            endDate: widget.endDate,
            dropOffTime: widget.dropOffTime,
            pickUpTime: widget.pickUpTime,
            totalAmount: total,
          ),
        ),
      );
    });
  }
}
