import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/presentation/controllers/login_controller.dart';
import '../../domain/entities/stock_entry_entity.dart';
import '../controllers/stock_controller.dart';

class AddStockEntryScreen extends ConsumerStatefulWidget {
  const AddStockEntryScreen({super.key});

  @override
  ConsumerState<AddStockEntryScreen> createState() => _AddStockEntryScreenState();
}

class _AddStockEntryScreenState extends ConsumerState<AddStockEntryScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedFacility = 'BHU Example';
  String? _selectedAttDrug = 'RHZE';
  DateTime _reportDate = DateTime.now();

  final _openingBalanceController = TextEditingController(text: '100');
  final _qtyNtpController = TextEditingController(text: '50');
  final _qtyDomesticController = TextEditingController(text: '10');
  final _utilityDispensedController = TextEditingController(text: '40');
  final _returnCoordinatorController = TextEditingController(text: '0');
  final _expiredDiscardedController = TextEditingController(text: '2');
  final _shortageDaysController = TextEditingController(text: '15');

  String _shortWithin3Months = 'Yes';
  String _shortageReviewQuarterly = 'Yes';

  final List<String> _facilities = [
    'BHU Example',
    'DHQ Hospital',
    'THQ Hospital',
    'District TB Clinic',
    'RHC Sector 4',
  ];

  final List<String> _attDrugs = [
    'RHZE',
    'RH',
    'Child FDC (RHZ)',
    'Isoniazid (H)',
    'Ethambutol (E)',
    'Pyrazinamide (Z)',
  ];

  @override
  void dispose() {
    _openingBalanceController.dispose();
    _qtyNtpController.dispose();
    _qtyDomesticController.dispose();
    _utilityDispensedController.dispose();
    _returnCoordinatorController.dispose();
    _expiredDiscardedController.dispose();
    _shortageDaysController.dispose();
    super.dispose();
  }

  int get _closingBalance {
    final opening = int.tryParse(_openingBalanceController.text) ?? 0;
    final ntp = int.tryParse(_qtyNtpController.text) ?? 0;
    final domestic = int.tryParse(_qtyDomesticController.text) ?? 0;
    final dispensed = int.tryParse(_utilityDispensedController.text) ?? 0;
    final returned = int.tryParse(_returnCoordinatorController.text) ?? 0;
    final expired = int.tryParse(_expiredDiscardedController.text) ?? 0;

    return (opening + ntp + domestic) - (dispensed + returned + expired);
  }

  void _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      final user = ref.read(currentUserProvider);
      final userId = user?.id ?? 709;
      final districtId = user?.districtId ?? 4;

      final newEntry = StockEntryEntity(
        localId: '${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        districtId: districtId,
        reportDate:
            '${_reportDate.year}-${_reportDate.month.toString().padLeft(2, '0')}-${_reportDate.day.toString().padLeft(2, '0')}',
        facilityName: _selectedFacility ?? 'N/A',
        attDrugName: _selectedAttDrug ?? 'N/A',
        openingBalance: int.tryParse(_openingBalanceController.text.trim()) ?? 0,
        qtyReceivedNtp: int.tryParse(_qtyNtpController.text.trim()) ?? 0,
        qtyReceivedDomestic: int.tryParse(_qtyDomesticController.text.trim()) ?? 0,
        utilityDispensed: int.tryParse(_utilityDispensedController.text.trim()) ?? 0,
        returnToCoordinator: int.tryParse(_returnCoordinatorController.text.trim()) ?? 0,
        expiredDiscarded: int.tryParse(_expiredDiscardedController.text.trim()) ?? 0,
        closingBalance: _closingBalance,
        shortWithin3Months: _shortWithin3Months,
        shortageReviewQuarterly: _shortageReviewQuarterly,
        shortageDays: int.tryParse(_shortageDaysController.text.trim()) ?? 0,
        isSynced: false,
      );

      await ref.read(stockControllerProvider.notifier).addEntry(newEntry);

      if (mounted) {
        context.go(AppRoutes.stockSuccess);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Stock Entry'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFieldLabel('Facility Name *'),
              DropdownButtonFormField<String>(
                initialValue: _selectedFacility,
                isExpanded: true,
                items: _facilities
                    .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedFacility = val),
              ),

              const SizedBox(height: 16),

              _buildFieldLabel('ATT Drug Name *'),
              DropdownButtonFormField<String>(
                initialValue: _selectedAttDrug,
                isExpanded: true,
                items: _attDrugs
                    .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedAttDrug = val),
              ),

              const SizedBox(height: 16),

              _buildFieldLabel('Report Date *'),
              InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _reportDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (picked != null) {
                    setState(() => _reportDate = picked);
                  }
                },
                child: IgnorePointer(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText:
                          '${_reportDate.year}-${_reportDate.month.toString().padLeft(2, '0')}-${_reportDate.day.toString().padLeft(2, '0')}',
                      prefixIcon: const Icon(Icons.calendar_month_outlined,
                          color: AppTheme.greyColor),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel('Opening Balance'),
                        TextFormField(
                          controller: _openingBalanceController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel('Qty Received (NTP)'),
                        TextFormField(
                          controller: _qtyNtpController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel('Qty Received (Dom)'),
                        TextFormField(
                          controller: _qtyDomesticController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel('Utility Dispensed'),
                        TextFormField(
                          controller: _utilityDispensedController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel('Return to Coord.'),
                        TextFormField(
                          controller: _returnCoordinatorController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel('Expired / Discarded'),
                        TextFormField(
                          controller: _expiredDiscardedController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Closing Balance Display Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.blueColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppTheme.blueColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Calculated Closing Balance:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.blackColor,
                      ),
                    ),
                    Text(
                      '$_closingBalance',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.blueColor,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel('Short in 3 Months?'),
                        DropdownButtonFormField<String>(
                          initialValue: _shortWithin3Months,
                          items: const [
                            DropdownMenuItem(value: 'Yes', child: Text('Yes')),
                            DropdownMenuItem(value: 'No', child: Text('No')),
                          ],
                          onChanged: (v) =>
                              setState(() => _shortWithin3Months = v ?? 'Yes'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel('Quarterly Review?'),
                        DropdownButtonFormField<String>(
                          initialValue: _shortageReviewQuarterly,
                          items: const [
                            DropdownMenuItem(value: 'Yes', child: Text('Yes')),
                            DropdownMenuItem(value: 'No', child: Text('No')),
                          ],
                          onChanged: (v) => setState(
                              () => _shortageReviewQuarterly = v ?? 'Yes'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _buildFieldLabel('Shortage Days'),
              TextFormField(
                controller: _shortageDaysController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'Enter shortage days',
                ),
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.save_outlined, color: AppTheme.whiteColor),
                  label: const Text('Save & Sync', style: TextStyle(fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.blueColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: AppTheme.blackColor,
        ),
      ),
    );
  }
}
