import 'package:material_ui/material_ui.dart';

import '../models/app_language.dart';
import '../models/notice.dart';
import '../state/app_state.dart';

Future<CommunityNotice?> showPostNoticeSheet({
  required BuildContext context,
  required AppState state,
  String initialBody = '',
  AppLanguage? initialLanguage,
}) {
  return showModalBottomSheet<CommunityNotice>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => _PostNoticeForm(
      state: state,
      initialBody: initialBody,
      initialLanguage: initialLanguage,
    ),
  );
}

class _PostNoticeForm extends StatefulWidget {
  const _PostNoticeForm({
    required this.state,
    this.initialBody = '',
    this.initialLanguage,
  });

  final AppState state;
  final String initialBody;
  final AppLanguage? initialLanguage;

  @override
  State<_PostNoticeForm> createState() => _PostNoticeFormState();
}

class _PostNoticeFormState extends State<_PostNoticeForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  late final TextEditingController _bodyController;
  final _dateController = TextEditingController(text: 'Tomorrow');
  final _timeController = TextEditingController(text: '9:00 AM – 12:00 PM');
  final _locationController = TextEditingController();
  final _contactController = TextEditingController();

  NoticeCategory _category = NoticeCategory.events;
  NoticeUrgency _urgency = NoticeUrgency.info;
  late String _neighbourhood;
  late AppLanguage _sourceLanguage;

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController(text: widget.initialBody);
    _neighbourhood = widget.state.profile.neighbourhood;
    _sourceLanguage = widget.initialLanguage ?? widget.state.preferredLanguage;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _locationController.dispose();
    _contactController.dispose();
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
                Text('Post Community Notice', style: textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  'Automatically generates quick summaries for all 12 neighbourhood languages.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _titleController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Notice Headline',
                    hintText: 'e.g., Water Tank Cleaning on Sunday',
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Enter a headline'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _bodyController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Full Message',
                    hintText: 'Share clear date, time, and what neighbours should do.',
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Enter notice details'
                      : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<NoticeCategory>(
                        initialValue: _category,
                        decoration: const InputDecoration(labelText: 'Category'),
                        items: NoticeCategory.values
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
                      child: DropdownButtonFormField<NoticeUrgency>(
                        initialValue: _urgency,
                        decoration: const InputDecoration(labelText: 'Priority'),
                        items: NoticeUrgency.values
                            .map(
                              (u) => DropdownMenuItem(
                                value: u,
                                child: Text(u.label),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _urgency = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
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
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<AppLanguage>(
                        initialValue: _sourceLanguage,
                        decoration:
                            const InputDecoration(labelText: 'Written In'),
                        items: AppLanguage.values
                            .map(
                              (l) => DropdownMenuItem(
                                value: l,
                                child: Text(l.nativeName),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _sourceLanguage = v);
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
                        controller: _dateController,
                        decoration: const InputDecoration(labelText: 'Date'),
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
                      child: TextFormField(
                        controller: _locationController,
                        decoration: const InputDecoration(
                          labelText: 'Location',
                          hintText: 'Community Hall',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _contactController,
                        decoration: const InputDecoration(
                          labelText: 'Helpline / Contact',
                          hintText: '555-0100',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    final created = widget.state.postNotice(
                      title: _titleController.text.trim(),
                      body: _bodyController.text.trim(),
                      category: _category,
                      urgency: _urgency,
                      neighbourhood: _neighbourhood,
                      sourceLanguage: _sourceLanguage,
                      effectiveDate: _dateController.text,
                      timeWindow: _timeController.text,
                      location: _locationController.text,
                      contact: _contactController.text,
                    );
                    Navigator.pop(context, created);
                  },
                  icon: const Icon(Icons.publish_rounded),
                  label: const Text('Publish & Translate Notice'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
