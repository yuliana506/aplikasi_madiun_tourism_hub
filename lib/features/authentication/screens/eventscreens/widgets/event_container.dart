import 'package:aplikasi_magang/features/authentication/controllers/event/event_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/eventscreens/widgets/image_event.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class CeventContainer extends StatelessWidget {
  const CeventContainer({
    super.key,
    required this.eventId,
    required this.toogleEvent,
    required this.image,
    required this.titleEvent,
    required this.dateEvent,
    required this.locationEvent,
    required this.description,
    required this.onTap,
  });

  final String eventId;
  final EventController toogleEvent;
  final String image;
  final String titleEvent;
  final String dateEvent;
  final String locationEvent;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);

    return InkWell(
      onTap: () => toogleEvent.toggleExpand(eventId),
      child: GestureDetector(
        onDoubleTap: onTap,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: dark ? Ccolors.darkGrey : Ccolors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              width: 2,
              color: dark ? Ccolors.dark : Ccolors.primary,
            ),
            boxShadow: [
              BoxShadow(
                color: Ccolors.primary.withOpacity(0.08),
                blurRadius: 20,
                spreadRadius: 0,
                offset: const Offset(0, 10),
              ),
            ],
          ),

          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 199,
                  width: 354,

                  child: CimageEvent(image: image, isNetworkImage: true),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            titleEvent,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(
                                  color: dark
                                      ? Ccolors.white
                                      : Ccolors.darkerGrey,
                                ),
                            textAlign: TextAlign.start,
                          ),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                dateEvent,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: dark
                                          ? Ccolors.white
                                          : Ccolors.darkerGrey,
                                    ),
                              ),
                              if (locationEvent.isNotEmpty) ...[
                                const SizedBox(width: 5),
                                Container(
                                  height: 8,
                                  width: 8,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Ccolors.grey.withOpacity(0.5),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  locationEvent,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: dark
                                            ? Ccolors.white
                                            : Ccolors.darkerGrey,
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                      Container(
                        // height: 55,
                        // width: 55,
                        decoration: BoxDecoration(
                          color: Ccolors.error,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Icon(
                            Icons.event_available_outlined,
                            color: dark ? Ccolors.white : Ccolors.darkerGrey,
                            size: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => toogleEvent.expandedEventId.value == eventId
                      ? Padding(
                          padding: const EdgeInsets.only(
                            top: 12,
                            left: 8,
                            right: 8,
                            bottom: 8,
                          ),
                          child: Text(
                            description,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: dark
                                      ? Ccolors.white
                                      : Ccolors.darkerGrey,
                                ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
