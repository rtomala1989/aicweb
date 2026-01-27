import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class MenuItem {
  final String id;
  final String title;
  final String? route;
  final dynamic icon; // puede ser IconData o null
  final List<MenuItem>? children;

  MenuItem({
    required this.id,
    required this.title,
    this.route,
    this.icon,
    this.children,
  });
}

final List<MenuItem> appMenuItems = [
  MenuItem(id: 'SGD',
    title: 'Seguridad',
    icon: MdiIcons.serverSecurity,
    children: [
      MenuItem(
        id: 'SGDM',
        title: 'Administración',
        icon: MdiIcons.applicationSettingsOutline,
        /*children: [
          MenuItem(title: 'Medidas', route: '/medidas', icon: Icons.straighten),
        ],*/
      ),
    ],
  ),
  MenuItem(
    id: 'CRP',
    title: 'Control de Reparto',
    icon: Icons.local_shipping,
    children: [
      MenuItem(id: 'CRPDDSH' , title: 'Principal', route: '/', icon: MdiIcons.viewDashboardVariantOutline),
      MenuItem(
        id: 'CRPM',
        title: 'Administración',
        icon: MdiIcons.applicationSettingsOutline,
        children: [
          MenuItem(id: 'CRPMMED', title: 'Medidas', route: '/medidas', icon: Icons.straighten),

          MenuItem(id: 'CRPMCAM', title: 'Camiones', route: '/camiones', icon: Icons.local_shipping),
          MenuItem(id: 'CRPMTRI', title: 'Tripulantes', route: '/tripulantes', icon: Icons.people),
          MenuItem(id: 'CRPMASG', title: 'Asignaciones', route: '/asignaciones', icon: Icons.assignment),
        ],
      ),
      MenuItem(
        id: 'CRPP',
        title: 'Procesos',
        icon: MdiIcons.applicationCogOutline,
        children: [
          MenuItem(id: 'CRPPGRP', title: 'Guía de Reparto', route: '/guia-reparto', icon: Icons.work),
          MenuItem(id: 'CRPPEXD', title: 'Exclusión de Doc.', route: '/exclusion-documentos', icon: Icons.block),
        ],
      ),
      MenuItem(
        id: 'CRPR',
        title: 'Reportes',
        icon: MdiIcons.printerOutline,
        children: [
          MenuItem(id: 'CRPRRGR', title: 'Guía de Reparto', route: '/reporte-guia-reparto', icon: Icons.bar_chart),
          MenuItem(id: 'CRPRRP1', title: 'Reporte 1', route: '/reporte1', icon: Icons.insert_chart),
          MenuItem(id: 'CRPRRP2', title: 'Reporte 2', route: '/reporte2', icon: Icons.insert_chart),
        ],
      ),
    ],
  ),
];
