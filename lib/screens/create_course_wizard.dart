import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/kamalingo_mascot.dart';

class CreateCourseWizard extends StatefulWidget {
  const CreateCourseWizard({super.key});

  @override
  State<CreateCourseWizard> createState() => _CreateCourseWizardState();
}

class _CreateCourseWizardState extends State<CreateCourseWizard> {
  int _currentStep = 0;
  final PageController _pageController = PageController();

  // Form data
  final _courseNameController = TextEditingController();
  final _courseDescriptionController = TextEditingController();
  String _selectedLanguagePair = 'lingala-french';

  final List<String> _steps = [
    'Détails du cours',
    'Niveaux',
    'Catégories',
    'Leçons',
    'Quiz',
    'Médias',
    'Confirmation',
  ];

  @override
  void dispose() {
    _courseNameController.dispose();
    _courseDescriptionController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() => _currentStep++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer un nouveau cours'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Progress Indicator
          Container(
            padding: const EdgeInsets.all(24),
            color: Colors.white,
            child: Column(
              children: [
                Row(
                  children: List.generate(_steps.length, (index) {
                    final isActive = index == _currentStep;
                    final isCompleted = index < _currentStep;
                    return Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 4,
                              decoration: BoxDecoration(
                                color: isCompleted || isActive
                                    ? AppTheme.primaryOrange
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                          if (index < _steps.length - 1)
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isCompleted || isActive
                                    ? AppTheme.primaryOrange
                                    : Colors.grey.shade300,
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 16),
                Text(
                  'Étape ${_currentStep + 1} sur ${_steps.length}: ${_steps[_currentStep]}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Step Content
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildStep1(),
                _buildStep2(),
                _buildStep3(),
                _buildStep4(),
                _buildStep5(),
                _buildStep6(),
                _buildStep7(),
              ],
            ),
          ),

          // Navigation Buttons
          Container(
            padding: const EdgeInsets.all(24),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton.icon(
                  onPressed: _currentStep > 0 ? _previousStep : null,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Précédent'),
                ),
                if (_currentStep < _steps.length - 1)
                  FilledButton.icon(
                    onPressed: _nextStep,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Suivant'),
                  )
                else
                  FilledButton.icon(
                    onPressed: () {
                      // TODO: Publish course
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Cours créé avec succès!'),
                          backgroundColor: AppTheme.primaryOrange,
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.publish),
                    label: const Text('Publier'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Step 1: Course Details
  Widget _buildStep1() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Détails du cours',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Remplissez les informations de base de votre cours',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 32),
          TextFormField(
            controller: _courseNameController,
            decoration: const InputDecoration(
              labelText: 'Nom du cours',
              hintText: 'Ex: Lingala-French Débutant',
              prefixIcon: Icon(Icons.book),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Veuillez entrer un nom de cours';
              }
              return null;
            },
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: _courseDescriptionController,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Description',
              hintText: 'Décrivez votre cours...',
              prefixIcon: Icon(Icons.description),
            ),
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            value: _selectedLanguagePair,
            decoration: const InputDecoration(
              labelText: 'Paire de langues',
              prefixIcon: Icon(Icons.language),
            ),
            items: const [
              DropdownMenuItem(
                value: 'lingala-french',
                child: Text('Lingala → Français'),
              ),
              DropdownMenuItem(
                value: 'kikongo-french',
                child: Text('Kikongo → Français'),
              ),
            ],
            onChanged: (value) {
              setState(() => _selectedLanguagePair = value!);
            },
          ),
        ],
      ),
    );
  }

  // Step 2: Levels
  Widget _buildStep2() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Niveaux (6 niveaux)',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Définissez les 6 niveaux de votre cours',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 32),
          ...List.generate(6, (index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppTheme.primaryOrange.withOpacity(0.1),
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: AppTheme.primaryOrange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text('Niveau ${index + 1}'),
                subtitle: const Text('Cliquez pour modifier'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Edit level
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  // Step 3: Categories
  Widget _buildStep3() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Catégories (12 par niveau)',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Organisez vos leçons en catégories',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 32),
          const Center(
            child: Column(
              children: [
                KamalingoMascotLarge(),
                SizedBox(height: 16),
                Text('Sélectionnez un niveau pour ajouter des catégories'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Step 4: Lessons
  Widget _buildStep4() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Leçons',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Créez des leçons avec texte, audio, images et traductions',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 32),
          const Center(
            child: Column(
              children: [
                KamalingoMascotLarge(),
                SizedBox(height: 16),
                Text('Sélectionnez une catégorie pour ajouter des leçons'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Step 5: Quizzes
  Widget _buildStep5() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quiz',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Créez des quiz interactifs (MCQ, audio, image)',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 32),
          const Center(
            child: Column(
              children: [
                KamalingoMascotLarge(),
                SizedBox(height: 16),
                Text('Ajoutez des quiz pour tester les connaissances'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Step 6: Media
  Widget _buildStep6() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Médias (Audio + Images)',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Téléchargez les fichiers audio et images pour votre cours',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: InkWell(
                    onTap: () {
                      // TODO: Upload audio
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.audiotrack,
                            size: 48,
                            color: AppTheme.accentOrange,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Upload Audio',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '.mp3, .wav',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Card(
                  child: InkWell(
                    onTap: () {
                      // TODO: Upload images
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.image,
                            size: 48,
                            color: AppTheme.secondaryOrange,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Upload Images',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '.png, .jpg, .webp',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Step 7: Confirmation
  Widget _buildStep7() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Confirmation',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Vérifiez les informations avant de publier',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 32),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Résumé du cours',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  _SummaryRow('Nom', _courseNameController.text.isEmpty ? 'Non défini' : _courseNameController.text),
                  _SummaryRow('Langues', _selectedLanguagePair == 'lingala-french' ? 'Lingala → Français' : 'Kikongo → Français'),
                  _SummaryRow('Niveaux', '6'),
                  _SummaryRow('Catégories', '72 (12 par niveau)'),
                  _SummaryRow('Leçons', 'À définir'),
                  _SummaryRow('Quiz', 'À définir'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _SummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

