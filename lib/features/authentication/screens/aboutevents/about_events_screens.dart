import 'package:aplikasi_magang/common/widgets/curvewidgets/curve_widget.dart';
import 'package:aplikasi_magang/data/models/events/event_models.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutevents/widgets/bottom_about_container.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/back_button_about.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/description_about.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/location_place.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/title_place.dart';
import 'package:aplikasi_magang/util/constants/colors.dart' show Ccolors;
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AboutEventsScreens extends StatelessWidget {
  const AboutEventsScreens({super.key, required this.events});

  final EventModel events;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final image = events.bannerImage ?? '';

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipPath(
                  clipper: CcustomCurveEdges(),
                  child: SizedBox(
                    height: 400,
                    width: MediaQuery.of(context).size.width,
                    child: image.isNotEmpty
                        ? Image.network(
                            image,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Image.asset(
                              Cimage.catalogSpotFoto1,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Image.asset(
                            Cimage.catalogSpotFoto1,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                Positioned(
                  top: 27,
                  left: 15,
                  child: BackButtonAbout(dark: dark),
                ),
              ],
            ),
            // date events
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                decoration: BoxDecoration(
                  color: Ccolors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Text(
                    _formatEventDate(events.startDate, events.endDate),
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Ccolors.accent),
                  ),
                ),
              ),
            ),
            const SizedBox(height: Csizes.spaceCategories),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CtitlePlace(title: events.title),
                        const SizedBox(height: 2),
                        ClocationPlace(
                          location: events.locationName ?? 'Madiun',
                          icon: Icons.place_outlined,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Csizes.spacerow),
                ],
              ),
            ),
            const SizedBox(height: 11),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Cdescripstionabout(
                dark: dark,
                descriptionabout:
                    events.description ?? 'Tidak ada deskripsi tersedia.',
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: bottom_back(event: events),
    );
  }
}

String _formatEventDate(DateTime start, DateTime end) {
  final formatter = DateFormat('d MMM yyyy', 'id_ID');
  final isSameDay =
      start.year == end.year &&
      start.month == end.month &&
      start.day == end.day;

  return isSameDay
      ? formatter.format(start)
      : '${formatter.format(start)} - ${formatter.format(end)}';
}
