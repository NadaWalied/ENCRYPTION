import 'package:equatable/equatable.dart';

class EncryptionState extends Equatable {
  final String resultText;
  final String selectedAlgorithm;
  final List<String> breakCandidates;
  final String foundKey;
  final bool loading;

  const EncryptionState({
    this.resultText = '',
    this.selectedAlgorithm = 'Caesar Cipher',
    this.breakCandidates = const [],
    this.foundKey = '',
    this.loading = false,
  });

  EncryptionState copyWith({
    String? resultText,
    String? selectedAlgorithm,
    List<String>? breakCandidates,
    String? foundKey,
    bool? loading,
  }) {
    return EncryptionState(
      resultText: resultText ?? this.resultText,
      selectedAlgorithm: selectedAlgorithm ?? this.selectedAlgorithm,
      breakCandidates: breakCandidates ?? this.breakCandidates,
      foundKey: foundKey ?? this.foundKey,
      loading: loading ?? this.loading,
    );
  }

  @override
  List<Object?> get props =>
      [resultText, selectedAlgorithm, breakCandidates, foundKey, loading];
}
