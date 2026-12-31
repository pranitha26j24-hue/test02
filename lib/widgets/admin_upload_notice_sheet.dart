import 'package:material_ui/material_ui.dart';

import '../models/app_language.dart';
import '../models/notice.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'responsive_layout.dart';
import 'section_header.dart';

/// Admin Upload Center allowing administrators to upload community notices as
/// **Text**, **Image Flyer**, or **PDF Document** with automatic multilingual
/// summaries across all 12 NotiLingo languages.
Future<CommunityNotice?> showAdminUploadNoticeSheet({
  required BuildContext context,
  required AppState state,
}) {
  return showModalBottomSheet<CommunityNotice>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => _AdminUploadNoticeForm(state: state),
  );
}

class _AdminUploadNoticeForm extends StatefulWidget {
  const _AdminUploadNoticeForm({required this.state});

  final AppState state;

  @override
  State<_AdminUploadNoticeForm> createState() => _AdminUploadNoticeFormState();
}

class _AdminUploadNoticeFormState extends State<_AdminUploadNoticeForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _fileNameController = TextEditingController();
  final _filePathController = TextEditingController();
  final _issuerController = TextEditingController(
    text: 'Ward 12 Municipal Admin Desk',
  );
  final _dateController = TextEditingController(text: 'Upcoming');
  final _timeController = TextEditingController(text: '9:00 AM – 5:00 PM');
  final _locationController = TextEditingController();
  final _contactController = TextEditingController(text: 'Admin Desk: 555-0101');

  NoticeAttachmentType _uploadType = NoticeAttachmentType.text;
  NoticeCategory _category = NoticeCategory.values.first;
  NoticeUrgency _urgency = NoticeUrgency.important;
  late String _neighbourhood;
  late AppLanguage _sourceLanguage;
  String _sizeLabel = '';
  int? _pageCount;

  @override
  void initState() {
    super.initState();
    _neighbourhood = widget.state.profile.neighbourhood;
    _sourceLanguage = widget.state.preferredLanguage;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _fileNameController.dispose();
    _filePathController.dispose();
    _issuerController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _locationController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  void _applySampleImage() {
    setState(() {
      _uploadType = NoticeAttachmentType.image;
      _fileNameController.text = 'health_camp_poster_2027.png';
      _filePathController.text = 'assets/uploads/health_camp_poster_2027.png';
      _sizeLabel = '1.4 MB • 1080×1350';
      _pageCount = null;
      if (_titleController.text.trim().isEmpty) {
        _titleController.text = 'Weekend Health & Eye Screening Flyer';
      }
      if (_bodyController.text.trim().isEmpty) {
        _bodyController.text =
            'Free community vaccination, blood pressure checkup, and eye screening poster uploaded by the municipal admin desk. Bring a photo ID card.';
      }
    });
  }

  void _applySamplePdf() {
    setState(() {
      _uploadType = NoticeAttachmentType.pdf;
      _fileNameController.text = 'municipal_water_schedule_2027.pdf';
      _filePathController.text = 'assets/uploads/municipal_water_schedule_2027.pdf';
      _sizeLabel = '420 KB';
      _pageCount = 3;
      if (_titleController.text.trim().isEmpty) {
        _titleController.text = 'Official Maintenance Circular (PDF)';
      }
      if (_bodyController.text.trim().isEmpty) {
        _bodyController.text =
            'Detailed 3-page PDF circular listing water tank cleaning dates, temporary tanker locations, and ward emergency helpline numbers.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    TintedIconBox(
                      icon: Icons.admin_panel_settings_rounded,
                      color: AppColors.royalBlue,
                      size: 42,
                      iconSize: 22,
                      radius: 13,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Admin Notice Upload',
                            style: textTheme.titleLarge,
                          ),
                          Text(
                            'Upload verified text, image flyers, or PDF circulars',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Upload format selector: Text / Image / PDF
                SegmentedButton<NoticeAttachmentType>(
                  segments: const [
                    ButtonSegment(
                      value: NoticeAttachmentType.text,
                      icon: Icon(Icons.article_outlined, size: 17),
                      label: Text('Text'),
                    ),
                    ButtonSegment(
                      value: NoticeAttachmentType.image,
                      icon: Icon(Icons.image_outlined, size: 17),
                      label: Text('Image'),
                    ),
                    ButtonSegment(
                      value: NoticeAttachmentType.pdf,
                      icon: Icon(Icons.picture_as_pdf_outlined, size: 17),
                      label: Text('PDF'),
                    ),
                  ],
                  selected: {_uploadType},
                  onSelectionChanged: (sel) {
                    setState(() {
                      _uploadType = sel.first;
                      if (_uploadType == NoticeAttachmentType.text) {
                        _fileNameController.clear();
                        _filePathController.clear();
                        _sizeLabel = '';
                        _pageCount = null;
                      }
                    });
                  },
                ),
                const SizedBox(height: 12),

                // Image / PDF attachment box
                if (_uploadType != NoticeAttachmentType.text) ...[
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _uploadType == NoticeAttachmentType.pdf
                          ? AppColors.urgentCrimsonSoft.withValues(
                              alpha: scheme.brightness == Brightness.dark
                                  ? 0.14
                                  : 0.7,
                            )
                          : AppColors.mintSoft.withValues(
                              alpha: scheme.brightness == Brightness.dark
                                  ? 0.14
                                  : 0.75,
                            ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _uploadType.color.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            TintedIconBox(
                              icon: _uploadType.icon,
                              color: _uploadType.color,
                              background: scheme.surface,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _uploadType == NoticeAttachmentType.image
                                        ? 'Attach Flyer / Notice Image'
                                        : 'Attach Official PDF Document',
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    _fileNameController.text.isEmpty
                                        ? (_uploadType == NoticeAttachmentType.image
                                            ? 'PNG / JPG / WEBP supported'
                                            : 'PDF up to 25 MB supported')
                                        : '${_fileNameController.text}${_sizeLabel.isNotEmpty ? ' • $_sizeLabel' : ''}',
                                    style: textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _fileNameController,
                          decoration: InputDecoration(
                            labelText: _uploadType == NoticeAttachmentType.image
                                ? 'Image File Name'
                                : 'PDF File Name',
                            hintText: _uploadType == NoticeAttachmentType.image
                                ? 'community_poster.png'
                                : 'ward_circular.pdf',
                            isDense: true,
                          ),
                          validator: (val) {
                            if (_uploadType != NoticeAttachmentType.text &&
                                (val == null || val.trim().isEmpty)) {
                              return 'Enter a file name or tap Attach Sample';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _filePathController,
                          decoration: const InputDecoration(
                            labelText: 'Document Path / URL (Optional)',
                            hintText: '/storage/emulated/0/Download/notice.pdf',
                            isDense: true,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: scheme.surface,
                              foregroundColor: _uploadType.color,
                              side: BorderSide(
                                color: _uploadType.color.withValues(alpha: 0.45),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            ),
                            onPressed: _uploadType == NoticeAttachmentType.image
                                ? _applySampleImage
                                : _applySamplePdf,
                            icon: const Icon(Icons.attach_file_rounded, size: 17),
                            label: Text(
                              _uploadType == NoticeAttachmentType.image
                                  ? 'Attach Sample Flyer Image'
                                  : 'Attach Sample PDF Circular',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                TextFormField(
                  controller: _titleController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Notice Title',
                    hintText: 'Clear headline residents will see first',
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Enter a notice title'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _bodyController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Notice Text / Extracted Summary',
                    hintText: 'Paste notice body or OCR summary for translation',
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Enter notice content'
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
                                child: Text(
                                  c.label,
                                  overflow: TextOverflow.ellipsis,
                                ),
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
                              (z) => DropdownMenuItem(value: z, child: Text(z)),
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
                        decoration: const InputDecoration(labelText: 'Language'),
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
                        onChanged: (v) {
                          if (v != null) setState(() => _sourceLanguage = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _issuerController,
                  decoration: const InputDecoration(
                    labelText: 'Issuing Authority / Office',
                    prefixIcon: Icon(Icons.verified_outlined),
                  ),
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
                          hintText: 'Ward Hall',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _contactController,
                        decoration: const InputDecoration(
                          labelText: 'Helpline',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    StatusPill(
                      label: 'Verified Admin Upload',
                      icon: Icons.verified_rounded,
                      foreground: AppColors.leafGreen,
                      background: AppColors.mintSoft,
                    ),
                    const SizedBox(width: 8),
                    StatusPill(
                      label: _uploadType.label,
                      icon: _uploadType.icon,
                      foreground: _uploadType.color,
                      background: _uploadType.softColor,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                ElevatedButton.icon(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    final attachment = _uploadType == NoticeAttachmentType.text
                        ? NoticeAttachment(
                            type: NoticeAttachmentType.text,
                            fileName: 'text_notice.txt',
                            sizeLabel:
                                '${_bodyController.text.trim().length} chars',
                          )
                        : NoticeAttachment(
                            type: _uploadType,
                            fileName: _fileNameController.text.trim(),
                            filePath: _filePathController.text.trim().isEmpty
                                ? null
                                : _filePathController.text.trim(),
                            sizeLabel: _sizeLabel.isEmpty
                                ? (_uploadType == NoticeAttachmentType.pdf
                                    ? 'PDF Document'
                                    : 'Image Flyer')
                                : _sizeLabel,
                            pageCount: _pageCount,
                            previewCaption: _titleController.text.trim(),
                          );

                    widget.state.setAdminMode(true);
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
                      issuer: _issuerController.text,
                      isAdminUpload: true,
                      attachment: attachment,
                    );
                    Navigator.pop(context, created);
                  },
                  icon: const Icon(Icons.cloud_upload_rounded),
                  label: Text('Publish Verified ${_uploadType.label} Notice'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
