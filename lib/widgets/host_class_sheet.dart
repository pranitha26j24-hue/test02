import 'package:material_ui/material_ui.dart';

import '../models/app_language.dart';
import '../models/community_class.dart';
import '../state/app_state.dart';

Future<CommunityClass?> showHostClassSheet({
  required BuildContext context,
  required AppState state,
}) {
  return showModalBottomSheet<CommunityClass>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => _HostClassForm(state: state),
  );
}

class _HostClassForm extends StatefulWidget {
  const _HostClassForm({required this.state});

  final AppState state;

  @override
  State<_HostClassForm> createState() => _HostClassFormState();
}

class _HostClassFormState extends State<_HostClassForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subtitleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _dayController = TextEditingController(text: 'Sunday');
  final _timeController = TextEditingController(text: '10:30 AM');
  final _venueController = TextEditingController();
  final _capacityController = TextEditingController(text: '16');
  final _feeController = TextEditingController(text: 'Free');

  ClassCategory _category = ClassCategory.language;
  late String _neighbourhood;
  late Set<AppLanguage> _teachingLanguages;

  @override
  void initState() {
    super.initState();
    _neighbourhood = widget.state.profile.neighbourhood;
    _teachingLanguages = {AppLanguage.en, widget.state.preferredLanguage};
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    _descriptionController.dispose();
    _dayController.dispose();
    _timeController.dispose();
    _venueController.dispose();
    _capacityController.dispose();
    _feeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 22),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Host a Neighbourhood Class', style: textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  'Share a skill with your neighbours — free or low-cost community sessions.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Class Title',
                    hintText: 'e.g., Basic Bicycle Repair Clinic',
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Enter a class title'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _subtitleController,
                  decoration: const InputDecoration(
                    labelText: 'Short Summary',
                    hintText: 'One-line pitch neighbours will see first',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'What Learners Will Do',
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Add a brief description'
                      : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<ClassCategory>(
                        initialValue: _category,
                        decoration: const InputDecoration(labelText: 'Category'),
                        items: ClassCategory.values
                            .map(
                              (c) => DropdownMenuItem(
                                value: c,
                                child: Text(c.label),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _category = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _neighbourhood,
                        decoration: const InputDecoration(labelText: 'Area'),
                        items: Neighbourhoods.selectableZones
                            .map(
                              (z) => DropdownMenuItem(
                                value: z,
                                child: Text(z),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _neighbourhood = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _dayController,
                        decoration: const InputDecoration(labelText: 'Day'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _timeController,
                        decoration: const InputDecoration(labelText: 'Time'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _venueController,
                        decoration: const InputDecoration(
                          labelText: 'Venue',
                          hintText: 'Green Park Hall',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _capacityController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Seats'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _feeController,
                  decoration: const InputDecoration(
                    labelText: 'Fee',
                    hintText: 'Free or \$5 materials',
                  ),
                ),
                const SizedBox(height: 12),
                Text('Teaching Languages', style: textTheme.labelLarge),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: AppLanguage.values.map((lang) {
                    final selected = _teachingLanguages.contains(lang);
                    return FilterChip(
                      label: Text(lang.nativeName),
                      selected: selected,
                      onSelected: (on) {
                        setState(() {
                          if (on) {
                            _teachingLanguages.add(lang);
                          } else if (_teachingLanguages.length > 1) {
                            _teachingLanguages.remove(lang);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    final cap = int.tryParse(_capacityController.text) ?? 16;
                    final cls = widget.state.hostClass(
                      title: _titleController.text,
                      subtitle: _subtitleController.text,
                      description: _descriptionController.text,
                      category: _category,
                      neighbourhood: _neighbourhood,
                      scheduleDay: _dayController.text,
                      scheduleTime: _timeController.text,
                      duration: '75 min',
                      venue: _venueController.text,
                      capacity: cap,
                      feeLabel: _feeController.text,
                      teachingLanguages: _teachingLanguages.toList(),
                    );
                    Navigator.pop(context, cls);
                  },
                  icon: const Icon(Icons.event_available_rounded),
                  label: const Text('Publish Class Listing'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
