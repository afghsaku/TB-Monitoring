import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../controllers/stock_controller.dart';

class FilterBottomSheet extends ConsumerStatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  ConsumerState<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends ConsumerState<FilterBottomSheet> {
  String? _selectedDrug;
  String? _selectedFacility;

  @override
  void initState() {
    super.initState();
    _selectedDrug = ref.read(selectedDrugFilterProvider);
    _selectedFacility = ref.read(selectedFacilityFilterProvider);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: AppTheme.blueColor),
                onPressed: () => Navigator.pop(context),
              ),
              const Text(
                'Filter',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.blackColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Drug Filter Dropdown
          const Text(
            'ATT Drug',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _selectedDrug ?? 'All Drugs',
            isExpanded: true,
            items: const [
              DropdownMenuItem(value: 'All Drugs', child: Text('All Drugs')),
              DropdownMenuItem(value: 'RHZE', child: Text('RHZE')),
              DropdownMenuItem(value: 'RH', child: Text('RH')),
              DropdownMenuItem(value: 'Child FDC (RHZ)', child: Text('Child FDC (RHZ)')),
              DropdownMenuItem(value: 'Isoniazid (H)', child: Text('Isoniazid (H)')),
            ],
            onChanged: (val) => setState(() => _selectedDrug = val),
          ),

          const SizedBox(height: 16),

          // Facility Filter Dropdown
          const Text(
            'Facility',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _selectedFacility ?? 'All Facilities',
            isExpanded: true,
            items: const [
              DropdownMenuItem(value: 'All Facilities', child: Text('All Facilities')),
              DropdownMenuItem(value: 'BHU Example', child: Text('BHU Example')),
              DropdownMenuItem(value: 'DHQ Hospital', child: Text('DHQ Hospital')),
              DropdownMenuItem(value: 'THQ Hospital', child: Text('THQ Hospital')),
              DropdownMenuItem(value: 'District TB Clinic', child: Text('District TB Clinic')),
            ],
            onChanged: (val) => setState(() => _selectedFacility = val),
          ),

          const SizedBox(height: 24),

          // Action Buttons: Clear & Apply
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ref.read(selectedDrugFilterProvider.notifier).state = null;
                    ref.read(selectedFacilityFilterProvider.notifier).state = null;
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.blueColor,
                    side: const BorderSide(color: AppTheme.blueColor),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Clear'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(selectedDrugFilterProvider.notifier).state = _selectedDrug;
                    ref.read(selectedFacilityFilterProvider.notifier).state = _selectedFacility;
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.blueColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Apply'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
