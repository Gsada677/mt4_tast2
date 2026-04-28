import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';
import 'package:untitled/Api_service.dart';
import 'package:untitled/get_model.dart';
part 'get_event.dart';
part 'get_state.dart';

class GetBloc extends Bloc<GetEvent, GetState> {
  final ApiService _apiService=ApiService();
  GetBloc() : super(GetInitial()) {
    on<GetEvents>((event, emit) async{
        try{
          emit(GetLoading(

          ));
          final List<GetModel>getbloc=await _apiService.future(event.name)
;
          emit(GetLoadaed(list:getbloc));

        }catch(e){
          print('Error');
        }

            }
    );
  }
}
