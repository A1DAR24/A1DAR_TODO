class AddPageState {
  final bool save;

  const AddPageState({required this.save});

  factory AddPageState.initial() => const AddPageState(save: false);

  AddPageState copyWith({
    bool? save
  }){
    return AddPageState(save: save ?? this.save);
  }
}