// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Bloc/authentication_cubit.dart';
import 'package:pickasso/Navigation/filActualite.dart';
import 'package:pickasso/main.dart';

import '../Entity/student.dart';

const drawerHeader = UserAccountsDrawerHeader(
  accountName: Text(
    "Account name",
  ),
  accountEmail: Text(
    "Account Email",
  ),
  currentAccountPicture: CircleAvatar(
    child: FlutterLogo(size: 42.0),
  ),
);

Widget constructConnectedUserAccountsDrawerHeader(
    BuildContext context, Student connectedStudent) {
  print(context.read<AuthenticationCubit>().state);

  return UserAccountsDrawerHeader(
    accountName: Text(connectedStudent!.username),
    accountEmail: Text(connectedStudent.mail),
    currentAccountPicture: CircleAvatar(
      backgroundImage: NetworkImage(connectedStudent.avatarId),
    ),
  );
}

Widget listViewMenu(BuildContext context, Student connectedStudent) {
  return CustomScrollView(
    physics: const NeverScrollableScrollPhysics(),
    slivers: [
      SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            constructConnectedUserAccountsDrawerHeader(
                context, connectedStudent),
            ListTile(
              title: const Text(
                "ACTUALITE",
              ),
              leading: const Icon(Icons.newspaper),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => FilActualite(
                          title: "Actualité",
                          connectedStudent: connectedStudent)),
                );
              },
            ),
            ListTile(
              title: const Text(
                "PROFIL",
              ),
              leading: const Icon(Icons.person),
              onTap: () {},
            ),
            ListTile(
              title: const Text(
                "RECHERCHE",
              ),
              leading: const Icon(Icons.search),
              onTap: () {},
            ),
            ListTile(
              title: const Text(
                "CARTE",
              ),
              leading: const Icon(Icons.map),
              onTap: () {},
            ),
            ListTile(
              title: const Text(
                "ABONNEMENTS",
              ),
              leading: const Icon(Icons.favorite),
              onTap: () {},
            ),
          ],
        ),
      ),
      SliverFillRemaining(
        hasScrollBody: false,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: ListTile(
            title: const Text(
              "DECONNEXION",
            ),
            leading: const Icon(Icons.power_settings_new),
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const MyHomePage(title: "Pick-asso")),
                (Route<dynamic> route) => false,
              );
            },
          ),
        ),
      )
    ],
  );
}
