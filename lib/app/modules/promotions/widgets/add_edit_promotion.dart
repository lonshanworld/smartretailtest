import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/promotion_model.dart';
import 'package:myapp/app/data/services/promotions_service.dart';

class AddEditPromotionPage extends StatefulWidget {
  final Promotion? promotion;

  const AddEditPromotionPage({super.key, this.promotion});

  @override
  State<AddEditPromotionPage> createState() => _AddEditPromotionPageState();
}

class _AddEditPromotionPageState extends State<AddEditPromotionPage> {
  final _formKey = GlobalKey<FormState>();
  final PromotionsService _promotionsService = Get.find<PromotionsService>();

  late String _id;
  late String _name;
  late String _description;
  late String _discountType;
  late double _discountValue;
  late double? _minOrderValue;
  late DateTime _startDate;
  late DateTime _endDate;
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    _id = widget.promotion?.id ?? DateTime.now().toIso8601String();
    _name = widget.promotion?.name ?? '';
    _description = widget.promotion?.description ?? '';
    _discountType = widget.promotion?.discountType ?? 'percentage';
    _discountValue = widget.promotion?.discountValue ?? 0.0;
    _minOrderValue = widget.promotion?.minOrderValue;
    _startDate = widget.promotion?.startDate ?? DateTime.now();
    _endDate = widget.promotion?.endDate ?? DateTime.now().add(const Duration(days: 30));
    _isActive = widget.promotion?.isActive ?? true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.promotion == null ? 'Add Promotion' : 'Edit Promotion'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
                onSaved: (value) => _name = value!,
              ),
              TextFormField(
                initialValue: _description,
                decoration: const InputDecoration(labelText: 'Description'),
                onSaved: (value) => _description = value!,
              ),
              DropdownButtonFormField<String>(
                value: _discountType,
                decoration: const InputDecoration(labelText: 'Discount Type'),
                items: const [
                  DropdownMenuItem(value: 'percentage', child: Text('Percentage')),
                  DropdownMenuItem(value: 'fixed_amount', child: Text('Fixed Amount')),
                ],
                onChanged: (value) => setState(() => _discountType = value!),
              ),
              TextFormField(
                initialValue: _discountValue.toString(),
                decoration: const InputDecoration(labelText: 'Discount Value'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
                onSaved: (value) => _discountValue = double.parse(value!),
              ),
              TextFormField(
                initialValue: _minOrderValue?.toString() ?? '',
                decoration: const InputDecoration(labelText: 'Minimum Order Value'),
                keyboardType: TextInputType.number,
                onSaved: (value) => _minOrderValue = value!.isEmpty ? null : double.parse(value),
              ),
              // Start and End Date Pickers
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: _startDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (date != null) {
                          setState(() => _startDate = date);
                        }
                      },
                      child: InputDecorator(
                        decoration: const InputDecoration(labelText: 'Start Date'),
                        child: Text('${_startDate.toLocal()}'.split(' ')[0]),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InkWell(
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: _endDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (date != null) {
                          setState(() => _endDate = date);
                        }
                      },
                      child: InputDecorator(
                        decoration: const InputDecoration(labelText: 'End Date'),
                        child: Text('${_endDate.toLocal()}'.split(' ')[0]),
                      ),
                    ),
                  ),
                ],
              ),
              SwitchListTile(
                title: const Text('Active'),
                value: _isActive,
                onChanged: (value) => setState(() => _isActive = value),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final promotion = Promotion(
        id: _id,
        name: _name,
        description: _description,
        discountType: _discountType,
        discountValue: _discountValue,
        minOrderValue: _minOrderValue,
        startDate: _startDate,
        endDate: _endDate,
        isActive: _isActive,
      );
      if (widget.promotion == null) {
        _promotionsService.createPromotion(promotion);
      } else {
        _promotionsService.updatePromotion(promotion);
      }
    }
  }
}
