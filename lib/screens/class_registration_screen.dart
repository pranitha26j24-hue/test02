import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/app_language.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/registration_pass_sheet.dart';
import '../widgets/responsive_layout.dart';

/// Full-page Class Registration Form containing Student Name, Class Name
/// selector, Contact Details, and an interactive Registration Date picker.
class ClassRegistrationScreen extends StatefulWidget {
  const ClassRegistrationScreen({
    super.key,
    this.initialClassId,
  });

  final String? initialClassId;

  @override
  State<ClassRegistrationScreen> createState() =>
      _ClassRegistrationScreenState();
}

class _ClassRegistrationScreenState extends State<ClassRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _studentNameController;
  late final TextEditingController _contactController;
  final _notesController = TextEditingController();

  late String _selectedClassId;
  late DateTime _registrationDate;
  int _seats = 1;
  late AppLanguage _supportLanguage;

  @override
  void initState() {
    super.initState();
    final state = context.read<AppState>();
    _studentNameController =
        TextEditingController(text: state.profile.displayName);
    _contactController = TextEditingController(
      text: state.profile.mobileNumber.isNotEmpty
          ? state.profile.mobileNumber
          : state.profile.email,
    );
    _selectedClassId = widget.initialClassId ??
        (state.classes.isNotEmpty ? state.classes.first.id : '');
    _registrationDate = DateTime.now();
    _supportLanguage = state.preferredLanguage;
  }

  @override
  void dispose() {
    _studentNameController.dispose();
    _contactController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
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
      helpText: 'Select Registration Date',
    );
    if (picked != null && mounted) {
      setState(() => _registrationDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final lang = state.preferredLanguage;
    final hPad = ResponsiveLayout.pageHorizontalPadding(context);

    final selectedClass = state.findClassById(_selectedClassId) ??
        (state.classes.isNotEmpty ? state.classes.first : null);
    final maxSelectable = selectedClass == null
        ? 1
        : (selectedClass.isFull ? 2 : selectedClass.seatsRemaining.clamp(1, 4));
    if (_seats > maxSelectable) _seats = 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Registration Form'),
      ),
      body: SafeArea(
        child: ResponsiveCenter(
          maxWidth: 680,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(hPad.left, 8, hPad.right, 28),
            child: Form(
              key: _formKey,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: scheme.outline),
                  boxShadow: AppColors.softShadow(scheme.brightness),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        TintedIconBox(
                          icon: Icons.assignment_ind_rounded,
                          color: AppColors.royalBlue,
                          size: 46,
                          iconSize: 24,
                          radius: 14,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Student Enrollment',
                                style: textTheme.titleLarge,
                              ),
                              Text(
                                'Complete details to reserve your neighbourhood class seat',
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // 1. Student Name
                    TextFormField(
                      controller: _studentNameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Student Name',
                        hintText: 'Enter full name of the student',
                        prefixIcon: Icon(Icons.person_outline_rounded),
                      ),
                      validator: (val) => (val == null || val.trim().length < 2)
                          ? 'Please enter the student name'
                          : null,
                    ),
                    const SizedBox(height: 14),

                    // 2. Class Name Dropdown
                    DropdownButtonFormField<String>(
                      initialValue: selectedClass?.id,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Class Name',
                        prefixIcon: Icon(Icons.school_outlined),
                      ),
                      items: state.classes.map((cls) {
                        final title = cls.translationFor(lang).title;
                        return DropdownMenuItem(
                          value: cls.id,
                          child: Text(
                            '$title (${cls.feeLabel})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _selectedClassId = val;
                            _seats = 1;
                          });
                        }
                      },
                    ),
                    if (selectedClass != null) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${selectedClass.scheduleDay}, ${selectedClass.scheduleTime} • ${selectedClass.venue} • ${selectedClass.isFull ? 'Waitlist open' : '${selectedClass.seatsRemaining} seats available'}',
                          style: textTheme.bodySmall?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),

                    // 3. Contact Details
                    TextFormField(
                      controller: _contactController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Contact Details (Phone or Email)',
                        hintText: 'e.g., +91 98765 43210 or you@example.com',
                        prefixIcon: Icon(Icons.contact_phone_outlined),
                      ),
                      validator: (val) => (val == null || val.trim().length < 5)
                          ? 'Please enter a valid phone number or email'
                          : null,
                    ),
                    const SizedBox(height: 14),

                    // 4. Registration Date Picker
                    InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: _pickDate,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Registration Date',
                          prefixIcon: Icon(Icons.calendar_today_rounded),
                          suffixIcon: Icon(Icons.edit_calendar_rounded),
                        ),
                        child: Text(
                          _formatDate(_registrationDate),
                          style: textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Seats & Language Help Row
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
                                child: Text(
                                  '${i + 1} ${i == 0 ? 'seat' : 'seats'}',
                                ),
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
                                  (l) => DropdownMenuItem(
                                    value: l,
                                    child: Text(
                                      l.nativeName,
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
                    const SizedBox(height: 14),

                    TextFormField(
                      controller: _notesController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Accessibility or Special Notes (Optional)',
                        hintText: 'Wheelchair seating, materials needed, etc.',
                      ),
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (selectedClass?.isFull ?? false)
                            ? scheme.secondary
                            : scheme.primary,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: selectedClass == null
                          ? null
                          : () async {
                              if (!_formKey.currentState!.validate()) return;
                              final reg = state.registerForClass(
                                classId: selectedClass.id,
                                attendeeName: _studentNameController.text,
                                contactInfo: _contactController.text,
                                seats: _seats,
                                supportLanguage: _supportLanguage,
                                notes: _notesController.text,
                                registrationDate: _registrationDate,
                              );
                              if (!context.mounted) return;
                              await showRegistrationPassSheet(
                                context: context,
                                communityClass:
                                    state.findClassById(selectedClass.id) ??
                                        selectedClass,
                                registration: reg,
                                preferredLanguage: lang,
                                onCancel: () =>
                                    state.cancelRegistration(selectedClass.id),
                              );
                              if (context.mounted) {
                                Navigator.of(context).pop(reg);
                              }
                            },
                      icon: Icon(
                        (selectedClass?.isFull ?? false)
                            ? Icons.hourglass_top_rounded
                            : Icons.check_circle_outline_rounded,
                      ),
                      label: Text(
                        (selectedClass?.isFull ?? false)
                            ? 'Submit Waitlist Registration'
                            : 'Submit Class Registration',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
