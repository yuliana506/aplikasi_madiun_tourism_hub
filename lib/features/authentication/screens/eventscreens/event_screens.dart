import 'package:aplikasi_magang/common/widgets/backgrounds/gradient_backgrounds.dart';
import 'package:aplikasi_magang/features/authentication/controllers/event/event_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutevents/about_events_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/eventscreens/widgets/event_container.dart';
import 'package:aplikasi_magang/features/authentication/screens/eventscreens/widgets/event_list.dart';
import 'package:aplikasi_magang/features/authentication/screens/homescreens/widgets/drawer_custom.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class EventScreens extends StatelessWidget {
  const EventScreens({super.key, });


  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final eventcontroller = Get.find<EventController>();
    

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          Ctext.appBarEventTitle,
          style: Theme.of(context).textTheme.headlineMedium!.apply(
            color: dark ? Ccolors.white : Ccolors.darkGrey,
          ),
        ),
        iconTheme: IconThemeData(
          color: dark ? Ccolors.white : Ccolors.darkerGrey,
        ),
      ),
      drawer: CdrawerCustom(),
      body: GradientBackground(
        child: SizedBox.expand(
          child: SafeArea(
            child: SingleChildScrollView(
              child: Obx(() {
                if (eventcontroller.isLoading.value) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 100),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (eventcontroller.events.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 100),
                    child: Text('belum ada event tersedia'),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CeventList(
                    itemCount: eventcontroller.events.length,
                    itemBuilder: (_, index) {
                      final event = eventcontroller.events[index];
                      return CeventContainer(
                        eventId: event.id.toString(),
                        toogleEvent: eventcontroller,
                        image: event.bannerImage ?? '',
                        titleEvent: event.title,
                        dateEvent: _formatEvenDate(
                          event.startDate,
                          event.endDate,
                        ),
                        locationEvent: event.locationName ?? '',
                        description:
                            event.description ?? 'tidak ada deskripsi tersedia', 
                        onTap: () => Get.to(() => AboutEventsScreens(events: event)),
                      );
                    },
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  String _formatEvenDate(DateTime start, DateTime end) {
    final formatter = DateFormat('d MMM yyyy', 'id_ID');
    final isSameDay =
        start.year == end.year &&
        start.month == end.month &&
        start.day == end.day;

    if (isSameDay) {
      return formatter.format(start);
    }

    return '${formatter.format(start)} - ${formatter.format(end)}';
  }
}
