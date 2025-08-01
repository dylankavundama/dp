import 'package:dp/styles.dart';
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
 
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:shimmer/shimmer.dart'; // Importez la bibliothèque Shimmer

class DreamInterpreterPage extends StatefulWidget {
  final String languageCode;

  const DreamInterpreterPage({super.key, required this.languageCode});

  @override
  State<DreamInterpreterPage> createState() => _DreamInterpreterPageState();
}

class _DreamInterpreterPageState extends State<DreamInterpreterPage> {
  final TextEditingController _dreamController = TextEditingController();
  final GenerativeModel _model = GenerativeModel(
    model: 'gemini-1.5-flash-latest',
    apiKey: 'AIzaSyCOAxEJBsghE_oYou_V5fiturruYQsbhzU',
  );

  String _dreamInterpretation = "";
  bool _isLoading = false;
  List<Map<String, String>> _history = [];
  late Map<String, dynamic> _localizedStrings;

  @override
  void initState() {
    super.initState();
    _initializeLocalizedStrings();
    _loadHistory();
  }

  void _initializeLocalizedStrings() {
    if (widget.languageCode == 'fr') {
      _localizedStrings = {
        'pageTitle': 'Interprète de Rêves Spirituel',
        'initialText': 'Décrivez votre rêve pour recevoir une interprétation.',
        'errorTextEmpty':
            'Veuillez décrire votre rêve avant de l\'interpréter.',
        'loadingText': 'Analyse de votre rêve...',
        'errorTextGeneric':
            'Aucune interprétation générée. Veuillez réessayer.',
        'errorTextFailed': 'Échec de la génération de l\'interprétation :',
        'textFieldLabel': 'Décrivez votre rêve',
        'textFieldHint':
            'Ex: J\'ai rêvé que je volais au-dessus d\'un vaste océan...',
        'buttonText': 'INTERPRÉTER MON RÊVE',
        'loadingIndicatorText': 'Analyse...',
        'promptTemplate': """
          J'ai eu le rêve suivant: "{dreamText}".
          Veuillez fournir une interprétation spirituelle ou religieuse de ce rêve. Concentrez-vous sur les symboles et thèmes spirituels courants, tels que la pureté, le conflit, les nouveaux départs ou les messages divins.
          Expliquez la signification possible des éléments clés du rêve.
          Terminez par une courte réflexion spirituelle ou un verset pertinent d'un livre saint (comme la Bible ou le Coran), en français.
          """,
        'historyButton': 'Historique',
        'clearHistoryButton': 'Effacer l\'historique',
        'noHistory': 'Aucun historique pour le moment.',
        'dreamLabel': 'Rêve :',
        'interpretationLabel': 'Interprétation :',
        'deleteConfirmationTitle': 'Confirmer la suppression',
        'deleteConfirmationMessage':
            'Êtes-vous sûr de vouloir supprimer cette entrée d\'historique ?',
        'cancelButton': 'Annuler',
        'deleteButton': 'Supprimer',
        'clearHistoryConfirmationTitle': 'Effacer l\'historique',
        'clearHistoryConfirmationMessage':
            'Êtes-vous sûr de vouloir effacer tout l\'historique des rêves ?',
      };
    } else {
      _localizedStrings = {
        'pageTitle': 'Spiritual Dream Interpreter',
        'initialText': 'Describe your dream to receive an interpretation.',
        'errorTextEmpty': 'Please describe your dream before interpreting.',
        'loadingText': 'Analyzing your dream...',
        'errorTextGeneric': 'No interpretation generated. Please try again.',
        'errorTextFailed': 'Failed to generate interpretation:',
        'textFieldLabel': 'Describe your dream',
        'textFieldHint': 'e.g., I dreamed I was flying over a vast ocean...',
        'buttonText': 'INTERPRET MY DREAM',
        'loadingIndicatorText': 'Analyzing...',
        'promptTemplate': """
          I had the following dream: "{dreamText}".
          Please provide a spiritual or religious interpretation of this dream. Focus on common spiritual symbols and themes, such as purity, conflict, new beginnings, or divine messages.
          Explain the possible meaning of the dream's key elements.
          Conclude with a short spiritual reflection or a relevant verse from a holy book (like the Bible or Quran).
          """,
        'historyButton': 'History',
        'clearHistoryButton': 'Clear History',
        'noHistory': 'No history yet.',
        'dreamLabel': 'Dream:',
        'interpretationLabel': 'Interpretation:',
        'deleteConfirmationTitle': 'Confirm Delete',
        'deleteConfirmationMessage':
            'Are you sure you want to delete this history entry?',
        'cancelButton': 'Cancel',
        'deleteButton': 'Delete',
        'clearHistoryConfirmationTitle': 'Clear History',
        'clearHistoryConfirmationMessage':
            'Are you sure you want to clear all dream history?',
      };
    }
    _dreamInterpretation = _localizedStrings['initialText'];
  }

  @override
  void dispose() {
    _dreamController.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String? historyString = prefs.getString('dream_history');
    if (historyString != null) {
      final List<dynamic> decodedList = json.decode(historyString);
      setState(() {
        _history = decodedList
            .cast<Map<String, dynamic>>()
            .map((item) => Map<String, String>.from(item))
            .toList();
      });
    }
  }

  Future<void> _saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String historyString = json.encode(_history);
    await prefs.setString('dream_history', historyString);
  }

  Future<void> _interpretDream() async {
    final String currentDream = _dreamController.text;
    if (currentDream.isEmpty) {
      _showErrorSnackBar(_localizedStrings['errorTextEmpty']);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await _model.generateContent([
        Content.text(_buildPromptText(currentDream)),
      ]);

      setState(() {
        if (response.text != null) {
          _dreamInterpretation = response.text!;
          _history.insert(0, {
            'dream': currentDream,
            'interpretation': _dreamInterpretation,
          });
          _saveHistory();
        } else {
          _dreamInterpretation = _localizedStrings['errorTextGeneric'];
        }
      });
    } catch (e) {
      setState(() {
        _dreamInterpretation =
            "${_localizedStrings['errorTextFailed']} ${e.toString()}";
      });
      debugPrint("Generation error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  String _buildPromptText(String dreamText) {
    final promptTemplate = _localizedStrings['promptTemplate'] as String;
    return promptTemplate.replaceAll("{dreamText}", dreamText);
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _showHistoryDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: Text(
            _localizedStrings['historyButton'],
            style: const TextStyle(color: textColor),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: _history.isEmpty
                ? Center(
                    child: Text(
                      _localizedStrings['noHistory'],
                      style: const TextStyle(color: hintColor),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: _history.length,
                    itemBuilder: (context, index) {
                      final entry = _history[index];
                      return Card(
                        color: Colors.grey[800],
                        margin: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_localizedStrings['dreamLabel']} ${entry['dream']}',
                                style: const TextStyle(
                                  color: textColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${_localizedStrings['interpretationLabel']} ${entry['interpretation']}',
                                style: const TextStyle(color: hintColor),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.redAccent),
                                  onPressed: () {
                                    _confirmDeleteEntry(index);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                _localizedStrings['cancelButton'],
                style: const TextStyle(color: primaryColor),
              ),
            ),
            if (_history.isNotEmpty)
              ElevatedButton(
                onPressed: _confirmClearHistory,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                ),
                child: Text(_localizedStrings['clearHistoryButton']),
              ),
          ],
        );
      },
    );
  }

  void _confirmDeleteEntry(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: Text(
            _localizedStrings['deleteConfirmationTitle'],
            style: const TextStyle(color: textColor),
          ),
          content: Text(_localizedStrings['deleteConfirmationMessage'],
              style: const TextStyle(color: hintColor)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                _localizedStrings['cancelButton'],
                style: const TextStyle(color: primaryColor),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _history.removeAt(index);
                });
                _saveHistory();
                Navigator.of(context).pop();
                Navigator.of(context).pop();
                _showHistoryDialog();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: Text(
                _localizedStrings['deleteButton'],
                style: const TextStyle(color: textColor),
              ),
            ),
          ],
        );
      },
    );
  }

  void _confirmClearHistory() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: Text(
            _localizedStrings['clearHistoryConfirmationTitle'],
            style: const TextStyle(color: textColor),
          ),
          content: Text(_localizedStrings['clearHistoryConfirmationMessage'],
              style: const TextStyle(color: hintColor)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                _localizedStrings['cancelButton'],
                style: const TextStyle(color: primaryColor),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _history.clear();
                });
                _saveHistory();
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: Text(
                _localizedStrings['clearHistoryButton'],
                style: const TextStyle(color: textColor),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgrnd,
      appBar: AppBar(
        title: Text(
          _localizedStrings['pageTitle'],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: backgrnd,
        foregroundColor: textColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: primaryColor),
            onPressed: _showHistoryDialog,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                controller: _dreamController,
                decoration: InputDecoration(
                  labelText: _localizedStrings['textFieldLabel'],
                  labelStyle: const TextStyle(color: hintColor),
                  hintText: _localizedStrings['textFieldHint'],
                  hintStyle: const TextStyle(color: hintColor),
                  filled: true,
                  fillColor: cardColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: primaryColor, width: 2),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                ),
                maxLines: 5,
                minLines: 3,
                style: const TextStyle(fontSize: 16, color: textColor),
                onChanged: (_) {
                  setState(() =>
                      _dreamInterpretation = _localizedStrings['initialText']);
                },
              ),
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 3,
                  ),
                ],
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [primaryColor, secondaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ElevatedButton(
                onPressed: _isLoading ? null : _interpretDream,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        _localizedStrings['buttonText'],
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(child: _buildResultsDisplay()),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsDisplay() {
    if (_isLoading) {
      return Shimmer.fromColors(
        baseColor: cardColor,
        highlightColor: Colors.grey[800]!,
        child: Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 16.0,
                  color: textColor,
                ),
                const SizedBox(height: 8.0),
                Container(
                  width: double.infinity,
                  height: 16.0,
                  color: textColor,
                ),
                const SizedBox(height: 8.0),
                Container(
                  width: 150.0,
                  height: 16.0,
                  color: textColor,
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      child: Card(
        color: cardColor,
        elevation: 8,
        shadowColor: Colors.black54,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.white12, width: 0.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            _dreamInterpretation,
            style: const TextStyle(fontSize: 16, height: 1.5, color: textColor),
          ),
        ),
      ),
    );
  }
}
