class SosState {
  final String? selectedOption;
  final String? imageUrl;
  final String? location;
  final bool isSending;

  SosState({
    this.selectedOption,
    this.imageUrl,
    this.location,
    this.isSending = false,
  });

  SosState copyWith({
    String? selectedOption,
    String? imageUrl,
    String? location,
    bool? isSending,
  }) {
    return SosState(
      selectedOption: selectedOption ?? this.selectedOption,
      imageUrl: imageUrl ?? this.imageUrl,
      location: location ?? this.location,
      isSending: isSending ?? this.isSending,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SosState &&
          runtimeType == other.runtimeType &&
          selectedOption == other.selectedOption &&
          imageUrl == other.imageUrl &&
          location == other.location &&
          isSending == other.isSending;

  @override
  int get hashCode =>
      selectedOption.hashCode ^
      imageUrl.hashCode ^
      location.hashCode ^
      isSending.hashCode;
}
