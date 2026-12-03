import 'package:material_ui/material_ui.dart';

import '../coming_soon/coming_soon_page.dart';
import '../../navigation/app_page_route.dart';
import '../../ui/app_box.dart';
import '../../ui/app_button.dart';
import '../../ui/app_colors.dart';
import '../../ui/app_text.dart';
import '../../ui/arrow_button.dart';
import '../../ui/dot_grid_background.dart';
import '../../ui/tactile_panel.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const _steps = [
    ('Welcome', 'A few quick details to make Prepable yours.'),
    ('Your curriculum', 'We’ll tailor grades to your education system.'),
    ('Your subjects', 'Choose what you’re studying. You can change this later.'),
    ('Grade breakdown', 'Set how your final grade is calculated.'),
  ];

  static const _systems = [
    'CBSE',
    'IB',
    'British Curriculum',
    'American Curriculum',
    'Other / Custom',
  ];

  static const _subjects = [
    'Mathematics',
    'English',
    'Physics',
    'Chemistry',
    'Biology',
    'History',
    'Geography',
    'Computer Science',
    'Economics',
    'Business',
    'Art',
    'Languages',
  ];

  int _step = 0;
  double _stepSlideDirection = 1;
  int? _grade;
  String? _system;
  final _nameController = TextEditingController();
  final Set<String> _selectedSubjects = {};
  final List<_Assessment> _assessments = [
    _Assessment('Periodic Test 1', 5),
    _Assessment('Half-Yearly', 15),
    _Assessment('Periodic Test 2', 5),
    _Assessment('Annual Exam', 75),
  ];

  int get _totalWeight =>
      _assessments.fold(0, (total, assessment) => total + assessment.weight);

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _goBack() {
    if (_step > 0) {
      setState(() {
        _stepSlideDirection = -1;
        _step--;
      });
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _continue() {
    if (_step < _steps.length - 1) {
      setState(() {
        _stepSlideDirection = 1;
        _step++;
      });
      return;
    }
    _finishOnboarding();
  }

  void _finishOnboarding() {
    Navigator.of(context).pushAndRemoveUntil(
      slidePageRoute<void>(
        builder: (_) => const ComingSoonPage(),
      ),
      (_) => false,
    );
  }

  Future<void> _addSubject() async {
    final subject = await showDialog<String>(
      context: context,
      builder: (context) => const _NameEntryDialog(
        title: 'Add a subject',
        hint: 'Subject name',
      ),
    );
    if (subject == null || subject.isEmpty || !mounted) return;
    setState(() => _selectedSubjects.add(subject));
  }

  Future<void> _addAssessment() async {
    final name = await showDialog<String>(
      context: context,
      builder: (context) => const _NameEntryDialog(
        title: 'Add an assessment',
        hint: 'Assessment name',
      ),
    );
    if (name == null || name.isEmpty || !mounted) return;
    setState(() => _assessments.add(_Assessment(name, 0, isCustom: true)));
  }

  @override
  Widget build(BuildContext context) {
    final step = _steps[_step];

    return Scaffold(
      backgroundColor: AppColors.page,
      body: Stack(
        children: [
          const Positioned.fill(child: DotGridBackground()),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 4, 20, 12),
                  child: Row(
                    children: [
                      ArrowButton(
                        label: 'Back',
                        onPressed: _goBack,
                      ),
                      const Spacer(),
                      Text(
                        'A FEW QUESTIONS',
                        style: AppText.caption.copyWith(
                          color: AppColors.ink,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'STEP ${_step + 1} OF ${_steps.length}',
                        style: AppText.caption.copyWith(
                          color: AppColors.muted,
                          fontSize: 10,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: List.generate(
                          _steps.length,
                          (index) => Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: index == _steps.length - 1 ? 0 : 6,
                              ),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  return Container(
                                    height: 5,
                                    decoration: BoxDecoration(
                                      color: AppColors.track,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                    alignment: Alignment.centerLeft,
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 320,
                                      ),
                                      curve: Curves.easeOutCubic,
                                      width: index <= _step
                                          ? constraints.maxWidth
                                          : 0,
                                      height: 5,
                                      decoration: BoxDecoration(
                                        color: AppColors.blue,
                                        borderRadius: BorderRadius.circular(99),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 320),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, animation) {
                            final slide = Tween<Offset>(
                              begin: Offset(0.1 * _stepSlideDirection, 0),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutCubic,
                              ),
                            );
                            return SlideTransition(
                              position: slide,
                              child: FadeTransition(
                                opacity: animation,
                                child: child,
                              ),
                            );
                          },
                          child: Column(
                            key: ValueKey(_step),
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(step.$1, style: AppText.pageTitle),
                              const SizedBox(height: 6),
                              Text(
                                step.$2,
                                style: AppText.body.copyWith(
                                  color: AppColors.muted,
                                ),
                              ),
                              const SizedBox(height: 24),
                              switch (_step) {
                                0 => _buildWelcomeStep(),
                                1 => _buildSystemStep(),
                                2 => _buildSubjectsStep(),
                                _ => _buildGradingStep(),
                              },
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_step == 3)
                          TextButton(
                            onPressed: _finishOnboarding,
                            child: Text(
                              'Set this up later',
                              style: AppText.bodyMedium.copyWith(
                                color: AppColors.muted,
                              ),
                            ),
                          ),
                        AppButton.primary(
                          label: _step == _steps.length - 1
                              ? 'Finish setup'
                              : 'Continue',
                          icon: Icons.arrow_forward_rounded,
                          onPressed: _continue,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('What should we call you?', style: AppText.cardTitle),
        const SizedBox(height: 8),
        TextField(
          controller: _nameController,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
          style: AppText.body,
          decoration: _fieldDecoration('Your name (optional)'),
        ),
        const SizedBox(height: 28),
        Text('Which grade are you in?', style: AppText.cardTitle),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 10,
          children: List.generate(12, (index) {
            final grade = index + 1;
            final selected = _grade == grade;
            return _GradeChoice(
              grade: grade,
              selected: selected,
              onPressed: () => setState(() => _grade = grade),
            );
          }),
        ),
        const SizedBox(height: 12),
        Text(
          'You can update this any time.',
          style: AppText.caption.copyWith(
            color: AppColors.muted,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }

  Widget _buildSystemStep() {
    return Column(
      children: _systems.map((system) {
        final selected = _system == system;
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: TactilePanel(
            label: system,
            onPressed: () => setState(() => _system = system),
            radius: 14,
            fill: selected ? AppColors.lime : AppColors.card,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      system,
                      style: AppText.cardTitle.copyWith(fontSize: 16),
                    ),
                  ),
                  Icon(
                    selected
                        ? Icons.check_circle_rounded
                        : Icons.circle_outlined,
                    color: selected ? AppColors.ink : AppColors.muted,
                    size: 22,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSubjectsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _selectedSubjects.isEmpty
              ? 'Select all that apply'
              : '${_selectedSubjects.length} selected',
          style: AppText.caption.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 10,
          children: _subjects.map((subject) {
            final selected = _selectedSubjects.contains(subject);
            return _SubjectChoice(
              label: subject,
              selected: selected,
              onPressed: () => setState(() {
                if (selected) {
                  _selectedSubjects.remove(subject);
                } else {
                  _selectedSubjects.add(subject);
                }
              }),
            );
          }).toList(),
        ),
        const SizedBox(height: 18),
        OutlinedButton.icon(
          onPressed: _addSubject,
          icon: const Icon(Icons.add_rounded),
          label: const Text('Add a custom subject'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.ink,
            textStyle: AppText.button,
            side: const BorderSide(color: AppColors.ink, width: 2),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGradingStep() {
    final balanced = _totalWeight == 100;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppBox(
          child: Column(
            children: [
              for (var index = 0; index < _assessments.length; index++) ...[
                if (index > 0) const Divider(height: 20),
                _AssessmentRow(
                  assessment: _assessments[index],
                  onEdit: () => _editAssessmentName(index),
                  onDecrease: () => _changeWeight(index, -5),
                  onIncrease: () => _changeWeight(index, 5),
                  onRemove: _assessments[index].isCustom
                      ? () => setState(() => _assessments.removeAt(index))
                      : null,
                ),
              ],
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: _addAssessment,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add assessment'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  textStyle: AppText.button,
                  side: const BorderSide(color: AppColors.ink, width: 1.5),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        DecoratedBox(
          decoration: BoxDecoration(
            color: balanced ? AppColors.lime : AppColors.mutedFill,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.ink, width: 2),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    balanced ? 'Total weightage' : 'Adjust weights to total 100%',
                    style: AppText.bodyMedium,
                  ),
                ),
                Text('$_totalWeight%', style: AppText.tabular),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'You can change or complete this later in settings.',
          style: AppText.caption.copyWith(
            color: AppColors.muted,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }

  Future<void> _editAssessmentName(int index) async {
    final assessment = _assessments[index];
    final name = await showDialog<String>(
      context: context,
      builder: (context) => _NameEntryDialog(
        title: 'Edit assessment',
        hint: 'Assessment name',
        initialValue: assessment.name,
        confirmLabel: 'Save',
      ),
    );
    if (name == null || name.isEmpty || !mounted) return;
    setState(() => assessment.name = name);
  }

  void _changeWeight(int index, int amount) {
    setState(() {
      final assessment = _assessments[index];
      assessment.weight =
          (assessment.weight + amount).clamp(0, 100).toInt();
    });
  }

  InputDecoration _fieldDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppText.body.copyWith(color: AppColors.muted),
      filled: true,
      fillColor: AppColors.card,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.ink, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.blue, width: 2),
      ),
    );
  }
}

class _GradeChoice extends StatelessWidget {
  const _GradeChoice({
    required this.grade,
    required this.selected,
    required this.onPressed,
  });

  final int grade;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: 'Grade $grade',
      child: GestureDetector(
        onTap: onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOut,
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.lime : AppColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.ink, width: 2),
            boxShadow: selected
                ? const []
                : const [
                    BoxShadow(
                      color: AppColors.ink,
                      offset: Offset(0, 3),
                      blurRadius: 0,
                    ),
                  ],
          ),
          child: Text(
            '$grade',
            style: AppText.cardTitle.copyWith(fontSize: 16),
          ),
        ),
      ),
    );
  }
}

class _SubjectChoice extends StatelessWidget {
  const _SubjectChoice({
    required this.label,
    required this.selected,
    required this.onPressed,
  });

  final String label;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onPressed(),
      showCheckmark: false,
      labelStyle: AppText.bodyMedium.copyWith(
        color: selected ? AppColors.card : AppColors.ink,
        fontSize: 13,
      ),
      backgroundColor: AppColors.card,
      selectedColor: AppColors.blue,
      side: const BorderSide(color: AppColors.ink, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 10),
    );
  }
}

class _Assessment {
  _Assessment(this.name, this.weight, {this.isCustom = false});

  String name;
  int weight;
  final bool isCustom;
}

class _AssessmentRow extends StatelessWidget {
  const _AssessmentRow({
    required this.assessment,
    required this.onEdit,
    required this.onDecrease,
    required this.onIncrease,
    this.onRemove,
  });

  final _Assessment assessment;
  final VoidCallback onEdit;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            assessment.name,
            style: AppText.bodyMedium.copyWith(fontSize: 13),
          ),
        ),
        IconButton(
          onPressed: onEdit,
          tooltip: 'Edit ${assessment.name}',
          visualDensity: VisualDensity.compact,
          color: AppColors.muted,
          icon: const Icon(Icons.edit_outlined, size: 17),
        ),
        if (onRemove != null)
          IconButton(
            onPressed: onRemove,
            tooltip: 'Remove ${assessment.name}',
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.close_rounded, size: 18),
          ),
        _WeightAdjustButton(
          icon: Icons.remove_rounded,
          label: 'Decrease ${assessment.name} weight',
          onPressed: onDecrease,
        ),
        SizedBox(
          width: 48,
          child: Text(
            '${assessment.weight}%',
            textAlign: TextAlign.center,
            style: AppText.bodyMedium,
          ),
        ),
        _WeightAdjustButton(
          icon: Icons.add_rounded,
          label: 'Increase ${assessment.name} weight',
          onPressed: onIncrease,
        ),
      ],
    );
  }
}

class _WeightAdjustButton extends StatelessWidget {
  const _WeightAdjustButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: IconButton(
        onPressed: onPressed,
        tooltip: label,
        style: IconButton.styleFrom(
          foregroundColor: AppColors.ink,
          backgroundColor: AppColors.card,
          side: const BorderSide(color: AppColors.ink, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: Icon(icon, size: 20),
      ),
    );
  }
}

class _NameEntryDialog extends StatefulWidget {
  const _NameEntryDialog({
    required this.title,
    required this.hint,
    this.initialValue = '',
    this.confirmLabel = 'Add',
  });

  final String title;
  final String hint;
  final String initialValue;
  final String confirmLabel;

  @override
  State<_NameEntryDialog> createState() => _NameEntryDialogState();
}

class _NameEntryDialogState extends State<_NameEntryDialog> {
  late final _controller = TextEditingController(text: widget.initialValue);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.page,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.ink, width: 2),
      ),
      title: Text(widget.title, style: AppText.cardTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        style: AppText.body,
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: AppText.body.copyWith(color: AppColors.muted),
          filled: true,
          fillColor: AppColors.card,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.ink, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.blue, width: 2),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text.trim()),
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
