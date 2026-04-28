import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/get_bloc.dart';
import 'package:untitled/get_model.dart';

class GetPage extends StatefulWidget {
  const GetPage({Key? key}) : super(key: key);

  @override
  _GetPageState createState() => _GetPageState();
}

class _GetPageState extends State<GetPage> {
  final GetBloc getBloc=GetBloc();

  @override
  void initState() {
    // TODO: implement initState
    getBloc.add(GetEvents(name: ''));
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: BlocBuilder<GetBloc,GetState>(
      bloc: getBloc,
      builder: (context ,state) {
        if (state is GetLoadaed) {
          return Column(
            children: [
              Text('${state.list[index].name}', style:
              TextStyle(fontSize: 50),),
              SizedBox(height: 12),
              Text('${state.list[index].desplay_name}', style:
              TextStyle(fontSize: 40),)

            ],
          );
        }
        return CircularProgressIndicator();
      }
        )
        );
      }
      }
        /*ListView.builder(itemCount: state.list.length,
              itemBuilder:(context, index) {
                final  model=state.list[index];
               return Text(model.name);
              }, );

        }
        return Text('');

      },
    )

    );
  }
}/*
