import 'package:flutter/material.dart';
import 'theme.dart';

class ReserveScreen extends StatelessWidget {
  const ReserveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'RESERVATIONS',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppTheme.primaryContainer,
            fontSize: 18,
            letterSpacing: 2.0,
          ),
        ),
        backgroundColor: AppTheme.surfaceContainerLow,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Book Your Table',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: 48,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Experience the sensory archive of Sri Lankan heritage.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppTheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 48),
            _buildTextField(context, 'Name', 'Enter your name'),
            const SizedBox(height: 24),
            _buildTextField(context, 'Date', 'DD/MM/YYYY', icon: Icons.calendar_today),
            const SizedBox(height: 24),
            _buildTextField(context, 'Guests', 'Number of guests', icon: Icons.people),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Reservation Request Sent!')),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'CONFIRM RESERVATION',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 14,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context, String label, String hint, {IconData? icon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall,
        ),
        const SizedBox(height: 8),
        TextField(
          style: Theme.of(context).textTheme.bodyLarge,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.onSurfaceVariant,
            ),
            suffixIcon: icon != null ? Icon(icon, color: AppTheme.outlineVariant) : null,
            filled: true,
            fillColor: AppTheme.surfaceContainerLow,
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: AppTheme.outlineVariant, width: 1),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: AppTheme.secondary, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
