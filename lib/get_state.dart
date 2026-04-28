
part of 'get_bloc.dart';

@immutable
sealed class GetState extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetInitial extends GetState {}
final class GetLoading extends GetState{

}
final class GetLoadaed extends GetState{
  final List<dynamic>list;

  GetLoadaed({ required this.list});
  @override
  // TODO: implement props
  List<Object?> get props => [list];
}
final class GetError extends GetState{}
