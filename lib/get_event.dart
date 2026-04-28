part of 'get_bloc.dart';

@immutable
sealed class GetEvent extends Equatable{}
final class GetEvents extends GetEvent{
  final String name;

  GetEvents({ required this.name});

  @override
  // TODO: implement props
  List<Object?> get props => [name];
}
