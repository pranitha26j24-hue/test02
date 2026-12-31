import 'package:material_ui/material_ui.dart';

import '../models/app_language.dart';
import '../models/community_class.dart';
import '../state/app_state.dart';

Future<ClassRegistration?> showRegisterClassSheet({
  required BuildContext context,
  required AppState state,
  required CommunityClass communityClass,
}) {
  return showModalBottomSheet<ClassRegistration>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => _RegisterClassForm(
      state: state,
      communityClass: communityClass,
    ),
  );
}

class _RegisterClassForm extends StatefulWidget {
  const _RegisterClassForm({
    required this.state,
    required this.communityClass,
  });

  final AppState state;
  final CommunityClass communityClass;

  @override
  State<_RegisterClassForm> createState() => _RegisterClassFormState();
}

class _RegisterClassFormState extends State<_RegisterClassForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _contactController;
  final _notesController = TextEditingController();
  DateTime _registrationDate = DateTime.now();
  int _seats = 1;
  late AppLanguage _supportLanguage;

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.state.profile.displayName);
    _contactController = TextEditingController(
      text: widget.state.profile.mobileNumber.isNotEmpty
          ? widget.state.profile.mobileNumber
          : widget.state.profile.email,
    );
    _supportLanguage = widget.state.preferredLanguage;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime dt) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _registrationDate,
      firstDate: now.subtract(const Duration(days: 7)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() => _registrationDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cls = widget.communityClass;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final maxSelectable = cls.isFull ? 2 : cls.seatsRemaining.clamp(1, 3);
    final isWaitlist = cls.isFull;
    final title = cls.translationFor(widget.state.preferredLanguage).title;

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
                Text(
                  isWaitlist ? 'Join Waitlist' : 'Class Registration',
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Class: $title • ${cls.scheduleDay}, ${cls.scheduleTime}',
                  style: textTheme.bodyMedium?.copyWith(color: scheme.primary),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Student Name',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Please enter the student name'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _contactController,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Contact Details (Phone or Email)',
                    prefixIcon: Icon(Icons.contact_phone_outlined),
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Please enter a phone number or email'
                      : null,
                ),
                const SizedBox(height: 12),
                InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: _pickDate,
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Registration Date',
                      prefixIcon: Icon(Icons.calendar_today_rounded),
                      suffixIcon: Icon(Icons.edit_calendar_rounded),
                    ),
                    child: Text(_formatDate(_registrationDate)),
                  ),
                ),
                const SizedBox(height: 12),

                // Seats & language preference row
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        initialValue: _seats,
                        decoration: const InputDecoration(
                          labelText: 'Seats',
                          prefixIcon: Icon(Icons.groups_outlined),
                        ),
                        items: List.generate(
                          maxSelectable,
                          (i) => DropdownMenuItem(
                            value: i + 1,
                            child: Text('${i + 1} ${i == 0 ? 'seat' : 'seats'}'),
                          ),
                        ),
                        onChanged: (val) {
                          if (val != null) setState(() => _seats = val);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<AppLanguage>(
                        initialValue: _supportLanguage,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Language Help',
                          prefixIcon: Icon(Icons.translate_rounded),
                        ),
                        items: AppLanguage.values
                            .map(
                              (lang) => DropdownMenuItem(
                                value: lang,
                                child: Text(
                                  lang.nativeName,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _supportLanguage = val);
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _notesController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Accessibility or Notes (optional)',
                    hintText: 'e.g., Wheelchair seating, bringing a senior parent',
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isWaitlist ? scheme.secondary : scheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    final reg = widget.state.registerForClass(
                      classId: cls.id,
                      attendeeName: _nameController.text,
                      contactInfo: _contactController.text,
                      seats: _seats,
                      supportLanguage: _supportLanguage,
                      notes: _notesController.text,
                      registrationDate: _registrationDate,
                    );
                    Navigator.pop(context, reg);
                  },
                  icon: Icon(
                    isWaitlist
                        ? Icons.hourglass_top_rounded
                        : Icons.confirmation_number_outlined,
                  ),
                  label: Text(
                    isWaitlist
                        ? 'Confirm Waitlist Spot'
                        : 'Confirm Registration (${cls.feeLabel})',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
