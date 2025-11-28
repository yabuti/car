import 'package:flutter/material.dart';

class PreOrderFilter extends StatefulWidget {
  final List<String> models;
  final List<String> conditions;
  final List<int> years;
  final String? initialSearch;
  final String? initialModel;
  final String? initialCondition;
  final int? initialYear;
  final double? initialMinMileage;
  final double? initialMaxMileage;
  final Function(String?, String?, String?, int?, double?, double?) onApply;
  final VoidCallback onReset;

  const PreOrderFilter({
    Key? key,
    required this.models,
    required this.conditions,
    required this.years,
    this.initialSearch,
    this.initialModel,
    this.initialCondition,
    this.initialYear,
    this.initialMinMileage,
    this.initialMaxMileage,
    required this.onApply,
    required this.onReset,
  }) : super(key: key);

  @override
  State<PreOrderFilter> createState() => _PreOrderFilterState();
}

class _PreOrderFilterState extends State<PreOrderFilter> {
  late TextEditingController _searchController;
  late TextEditingController _minMileageController;
  late TextEditingController _maxMileageController;
  
  String? _selectedModel;
  String? _selectedCondition;
  int? _selectedYear;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialSearch);
    _minMileageController = TextEditingController(
      text: widget.initialMinMileage?.toString() ?? '',
    );
    _maxMileageController = TextEditingController(
      text: widget.initialMaxMileage?.toString() ?? '',
    );
    _selectedModel = widget.initialModel;
    _selectedCondition = widget.initialCondition;
    _selectedYear = widget.initialYear;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _minMileageController.dispose();
    _maxMileageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filter Pre-Order Cars',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(),
              
              // Scrollable Content
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    // Search
                    const Text(
                      'Search',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        hintText: 'Search by car name',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Model
                    const Text(
                      'Model',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedModel,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      hint: const Text('All Models'),
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('All Models'),
                        ),
                        ...widget.models.map((model) {
                          return DropdownMenuItem(
                            value: model,
                            child: Text(model),
                          );
                        }).toList(),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedModel = value;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    
                    // Year
                    const Text(
                      'Year',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<int>(
                      value: _selectedYear,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      hint: const Text('All Years'),
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('All Years'),
                        ),
                        ...widget.years.map((year) {
                          return DropdownMenuItem(
                            value: year,
                            child: Text(year.toString()),
                          );
                        }).toList(),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedYear = value;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    
                    // Condition
                    const Text(
                      'Condition',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...widget.conditions.map((condition) {
                      return RadioListTile<String>(
                        title: Text(condition),
                        value: condition,
                        groupValue: _selectedCondition,
                        onChanged: (value) {
                          setState(() {
                            _selectedCondition = value;
                          });
                        },
                      );
                    }).toList(),
                    RadioListTile<String>(
                      title: const Text('All'),
                      value: '',
                      groupValue: _selectedCondition ?? '',
                      onChanged: (value) {
                        setState(() {
                          _selectedCondition = null;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    
                    // Mileage Range
                    const Text(
                      'Mileage Range (km)',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _minMileageController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: 'Min Mileage',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _maxMileageController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: 'Max Mileage',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Buttons
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: widget.onReset,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Reset Filters'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        final search = _searchController.text.isEmpty
                            ? null
                            : _searchController.text;
                        final minMileage = _minMileageController.text.isEmpty
                            ? null
                            : double.tryParse(_minMileageController.text);
                        final maxMileage = _maxMileageController.text.isEmpty
                            ? null
                            : double.tryParse(_maxMileageController.text);

                        widget.onApply(
                          search,
                          _selectedModel,
                          _selectedCondition,
                          _selectedYear,
                          minMileage,
                          maxMileage,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Apply Filters'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
