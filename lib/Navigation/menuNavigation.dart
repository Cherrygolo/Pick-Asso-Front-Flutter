// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:pickasso/Navigation/filActualitePage.dart';
import 'package:pickasso/Navigation/rechercheAssociationPage.dart';
import 'package:pickasso/main.dart';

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

Widget listViewMenu(BuildContext context) {
  return CustomScrollView(
    physics: NeverScrollableScrollPhysics(),
    slivers: [
      SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            drawerHeader,
            ListTile(
              title: const Text(
                "ACTUALITE",
              ),
              leading: const Icon(Icons.newspaper),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          const FilActualite(title: "Actualité")),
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
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                      const RechercheAssociation(title: "Recherche d'association")),
                );
              },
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
