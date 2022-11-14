import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Bloc/fil_actualite_cubit.dart';

class FilActualite extends StatefulWidget {
  const FilActualite({super.key, required this.title});

  final String title;

  @override
  State<FilActualite> createState() => _FilActualiteState();
}

class _FilActualiteState extends State<FilActualite> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FilActualiteCubit(),
      child: BlocBuilder<FilActualiteCubit, FilActualiteState>(
        builder: (context, state) {
          if (state is FilActualiteInitial) {
            context.read<FilActualiteCubit>().getEvents();
            return const Text("Démarrage de l'application ");
          } else if (state is FilActualiteLoading) {
            return const Text("En cours de récupération des evenements");
          } else if (state is FilActualiteLoaded) {
            return SafeArea(
              child: ListView.builder(
                  itemCount: state.listEvent.length,
                  itemBuilder: (context, i) {
                    return SizedBox(
                      height: 500,
                      child: Card(
                        child: Column(
                          children: [
                            const Padding(padding: EdgeInsets.all(20.0)),
                            Row(
                              children: [
                                Text(state.listEvent[i].name,
                                style: const TextStyle(
                                  fontSize: 35,
                                  color: PICKASSO_RED_COLOR,
                                )),
                              ],
                            ),
                            const Padding(padding: EdgeInsets.all(20.0)),
                            Row(
                              children: [
                                Flexible(
                                  child : Text(state.listEvent[i].description,
                                  overflow: TextOverflow.clip,
                                 ),
                                )
                                
                              ],
                            ),
                            const Padding(padding: EdgeInsets.all(20.0)),
                            Row(
                              children: [
                                Text("${state.listEvent[i].prix} € | ${state.listEvent[i].nbplace} place au total"),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
            );
          } else {
            return const Text("Erreur lors du démarrage de l'application");
          }
        },
      ),
    );
  }
}
