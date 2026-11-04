import 'package:aplikasi_magang/features/authentication/controllers/monuments/monuments_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/roadmap/roadmap_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/widgets/onnodetap_widget.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/widgets/roadmap_header.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/widgets/roadmap_node.dart';
import 'package:aplikasi_magang/features/authentication/screens/roadmapscreens/widgets/roadmap_path_painter.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class RoadmapScreens extends StatelessWidget {
  const RoadmapScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RoadmapController());
    final dark = ChelperDictionary.isDarkMode(context);


    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: dark? Ccolors.white : Ccolors.darkerGrey
        ),

      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.items.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(
              color: Ccolors.primary,
            ),
          );
          
        }
        if (controller.items.isEmpty) {
          return Center(
            child: Text(
              '${controller.errorMessage.value}'
            ),
          );
        }
        final items = controller.items;

        return RefreshIndicator(
          color: Ccolors.primary,
           
          onRefresh: controller.loadRoadmap,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
               RoadmapHeader(
                visited: controller.visitedCount, 
                total: controller.totalCount, 
                dark: dark),
                const SizedBox(height: 24,),
                Stack(
                  children: [
                    Positioned.fill(child: 
                    CustomPaint(
                      painter: RoadmapPathPainter(
                        statuses: items.map((i) => i.status).toList(), 
                        activeColor: Ccolors.primary, 
                        lockedColor: Ccolors.grey),
                    )),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for(var i = 0; i < items.length; i++)
                        SizedBox(
                          height: RoadmapLayout.rowHeight,
                          child: RoadmapNode(
                            item: items[i], 
                            index: i, 
                            dark: dark,
                             onTap: ()=> onNodeTap(items[i])),
                        )
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 32,)
                
              ],
            ),
          ),);
      }),
    );
  }
}

