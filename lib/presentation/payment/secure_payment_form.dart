import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/validators/validation_service.dart';
import '../../core/security/rate_limiter.dart';

class SecurePaymentForm extends StatefulWidget {
  final double amount;
  final String orderId;
  final Function(Map<String, dynamic>) onSuccess;
  
  const SecurePaymentForm({
    super.key,
    required this.amount,
    required this.orderId,
    required this.onSuccess,
  });

  @override
  State<SecurePaymentForm> createState() => _SecurePaymentFormState();
}

class _SecurePaymentFormState extends State<SecurePaymentForm> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  final _nameController = TextEditingController();
  
  final PaymentRateLimiter _rateLimiter = PaymentRateLimiter();
  bool _isProcessing = false;
  
  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _nameController.dispose();
    super.dispose();
  }
  
  void _formatCardNumber(String value) {
    final cleaned = value.replaceAll(RegExp(r'\s+'), '');
    final chunks = <String>[];
    for (int i = 0; i < cleaned.length; i += 4) {
      chunks.add(cleaned.substring(i, (i + 4).clamp(0, cleaned.length)));
    }
    final formatted = chunks.join(' ');
    _cardNumberController.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
  
  void _formatExpiry(String value) {
    final cleaned = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (cleaned.length >= 2) {
      final formatted = '${cleaned.substring(0, 2)}/${cleaned.substring(2, 4)}';
      _expiryController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }
  
  Future<void> _processPayment() async {
    if (!_formKey.currentState!.validate()) return;
    
    final ipKey = 'payment_${widget.orderId}';
    if (!_rateLimiter.isAllowed(ipKey)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Too many payment attempts. Please try again later.')),
      );
      return;
    }
    
    setState(() => _isProcessing = true);
    
    await Future.delayed(const Duration(seconds: 2));
    
    // Process payment (simulated)
    final paymentData = {
      'orderId': widget.orderId,
      'amount': widget.amount,
      'last4': _cardNumberController.text.substring(_cardNumberController.text.length - 4),
      'status': 'success',
      'timestamp': DateTime.now().toIso8601String(),
    };
    
    widget.onSuccess(paymentData);
    setState(() => _isProcessing = false);
  }
  
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Card Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Cardholder Name',
              hintText: 'John Doe',
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(),
            ),
            validator: (value) => ValidationService.validateName(value, field: 'Cardholder name'),
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _cardNumberController,
            decoration: const InputDecoration(
              labelText: 'Card Number',
              hintText: '1234 5678 9012 3456',
              prefixIcon: Icon(Icons.credit_card),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            maxLength: 19,
            onChanged: _formatCardNumber,
            validator: (value) => ValidationService.validateCardNumber(value),
          ),
          const SizedBox(height: 16),
          
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _expiryController,
                  decoration: const InputDecoration(
                    labelText: 'Expiry Date',
                    hintText: 'MM/YY',
                    prefixIcon: Icon(Icons.calendar_today),
                    border: OutlineInputBorder(),
                  ),
                  maxLength: 5,
                  onChanged: _formatExpiry,
                  validator: (value) => ValidationService.validateExpiryDate(value),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: _cvvController,
                  decoration: const InputDecoration(
                    labelText: 'CVV',
                    hintText: '123',
                    prefixIcon: Icon(Icons.security),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  maxLength: 4,
                  validator: (value) => ValidationService.validateCVV(value),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Security notice
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.security, color: AppColors.success),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Your payment information is encrypted and secure.',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          SizedBox(
            width: double.infinity,
            height: 56,
            child: _isProcessing
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: _processPayment,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      'Pay \$${widget.amount.toStringAsFixed(2)} Securely',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
