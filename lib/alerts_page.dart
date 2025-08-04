import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:skysense/new_displays.dart';
import 'package:skysense/ui_helper.dart';
import '../l10n/app_localizations.dart';


Widget alertBadge(name, text, data, ColorScheme palette) {
  return Padding(
    padding: const EdgeInsets.only(right: 3.0, top: 3, bottom: 3),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        comfortatext("$name:", 15, data.settings, color: palette.onSurface),
        Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: palette.secondaryContainer,
            ),
            padding: const EdgeInsets.only(left: 7, right: 7, top: 6, bottom: 6),
            child: comfortatext(text, 13, data.settings, color: palette.onSecondaryContainer),
          ),
        )
      ],
    ),
  );
}

class AlertsPage extends StatefulWidget {
  final data;

  const AlertsPage({Key? key, required this.data})
      : super(key: key);

  @override
  _AlertsPageState createState() =>
      _AlertsPageState(data: data);
}

class _AlertsPageState extends State<AlertsPage> {

  final data;

  _AlertsPageState({required this.data});

  @override
  void initState() {
    super.initState();
  }

  void goBack() {
    HapticFeedback.selectionClick();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    
    final ColorScheme palette = data.current.palette;

    return Material(
      color: palette.surface,
      child: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar.large(
            leading:
            IconButton(icon: Icon(Icons.arrow_back, color: palette.primary,),
                onPressed: () {
                  goBack();
                }),
            title: comfortatext(
                AppLocalizations.of(context)!.alertsCapital, 30, data.settings,
                color: palette.secondary),
            backgroundColor: palette.surface,
            pinned: false,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(data.alerts.length, (index) {
                  final alert = data.alerts[index];
                  return Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30, top: 35, bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        comfortatext(alert.event, 23, data.settings, color: palette.primary),
                        Padding(
                          padding: const EdgeInsets.only(top: 25, left: 3),
                          child: comfortatext(alert.headline, 16, data.settings, color: palette.onSurface),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: 20, left: 3, bottom: 20),
                          child: Container(
                            padding: const EdgeInsets.only(left: 15, bottom: 3, top: 3),
                            decoration: BoxDecoration(
                                border: Border(left:
                                BorderSide(width: 2, color: palette.secondaryContainer),
                            )
                            ),
                            child: comfortatext(alert.desc, 16, data.settings, color: palette.outline)
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(bottom: 20, top: 5),
                          child: comfortatext("${data.alerts[index].start} - ${data.alerts[index].end}", 15, data.settings,
                              color: palette.primary),
                        ),
                        
                        Wrap(
                          children: [
                            alertBadge(AppLocalizations.of(context)!.severity, alert.severity, data, palette),
                            alertBadge(AppLocalizations.of(context)!.certainty, alert.certainty, data, palette),
                            alertBadge(AppLocalizations.of(context)!.urgency, alert.urgency, data, palette),
                          ],
                        ),

                        Padding(
                          padding: const EdgeInsets.only(left: 2, top: 15),
                          child: comfortatext("${AppLocalizations.of(context)!.areas}:", 16, data.settings, color: palette.primary),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 20, top: 5),
                          child: comfortatext(alert.areas, 15, data.settings,
                              color: palette.outline),
                        ),

                        if (index != data.alerts.length - 1)Padding(
                          padding: const EdgeInsets.only(left: 4, right: 4, top: 30, bottom: 10),
                          child: CustomPaint(
                            painter: WavePainter(
                                0, palette.secondaryContainer,
                                darken(palette.surfaceContainerHighest, 0.03),
                                1),
                            child: const SizedBox(
                              width: double.infinity,
                              height: 8.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            )
          ),
        ],
      ),
    );
  }
}