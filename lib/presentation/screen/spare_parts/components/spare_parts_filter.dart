import 'package:flutter/material.dart';
import '../../../../data/model/spare_parts/spare_part_model.dart';

class SparePartsFilter extends StatefulWidget {
  final List<SparePartCategory> categories;
  final List<String> conditions;
  final String? initialSearch;
  final String? initialCategory;
  final String? initialCondition;
  final double? initialMinPrice;
  final double? initialMaxPrice;
  final Function(String?, String?, String?, double?, double?) onApply;
  final VoidCallback onReset;

  const SparePartsFilter({
    Key? key,
    required this.categories,
    required this.conditions,
    this.initialSearch,
    this.initialCategory,
    this.initialCondition,
    this.initialMinPrice,
    this.initialMaxPrice,
    required this.onApply,
    required this.onReset,
  }) : super(key: key);

  @override
  State<SparePartsFilter> createState() => _SparePartsFilterState();
}

class _SparePartsFilterState extends State<SparePartsFilter> {
  late TextEditingController _searchController;
  late TextEditingController _minPriceController;
  late TextEditingController _maxPriceController;
  
  String? _selectedCategory;
  String? _selectedCondition;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialSearch);
    _minPriceController = TextEditingController(
      text: widget.initialMinPrice?.toString() ?? '',
    );
    _maxPriceController = TextEditingController(
      text: widget.initialMaxPrice?.toString() ?? '',
    );
    _selectedCategory = widget.initialCategory;
    _selectedCondition = widget.initialCondition;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _minPriceController.dispose();
    _maxPriceController.dispose();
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
                    'Search & Filters',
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
                      'Keywords',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        hintText: 'Search by name or compatible model',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Category
                    const Text(
                      'Category',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      hint: const Text('All Categories'),
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('All Categories'),
                        ),
                        ...widget.categories.map((category) {
                          return DropdownMenuItem(
                            value: category.slug,
                            child: Text(category.name),
                          );
                        }).toList(),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedCategory = value;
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
                    
                    // Price Range
                    const Text(
                      'Price Range (USD)',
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
                            controller: _minPriceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: 'Min Price',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _maxPriceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: 'Max Price',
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
                        final minPrice = _minPriceController.text.isEmpty
                            ? null
                            : double.tryParse(_minPriceController.text);
                        final maxPrice = _maxPriceController.text.isEmpty
                            ? null
                            : double.tryParse(_maxPriceController.text);

                        widget.onApply(
                          search,
                          _selectedCategory,
                          _selectedCondition,
                          minPrice,
                          maxPrice,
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
