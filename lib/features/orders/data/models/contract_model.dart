class ContractModel {
  final String title;
  final String imageUrl;
  final bool? isSelected;
  final bool? isAccepted;

  const ContractModel({
    required this.title, 
    required this.imageUrl,
    this.isSelected = false,
    this.isAccepted = false,
  });

  ContractModel copyWith({
    String? title,
    String? imageUrl,
    bool? isSelected,
    bool? isAccepted,
  }) {
    return ContractModel(
      title: title ?? this.title,
      imageUrl: imageUrl ?? this.imageUrl,
      isSelected: isSelected ?? this.isSelected,
      isAccepted: isAccepted ?? this.isAccepted,
    );
  }
}