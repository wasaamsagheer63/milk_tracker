import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:milk_tracker/database/objectbox.dart';
import 'package:milk_tracker/widget_components/buttons.dart';
import 'package:milk_tracker/widget_components/pricing_card.dart';
import 'package:milk_tracker/widget_components/text_field_component.dart';

import '../view_models/settings_view_model.dart';

class SettingsView extends GetView<SettingsViewModel> {
 final ObjectBox objectBox;
 final SettingsCard settingsCard = SettingsCard();


 final Buttons buttons = Buttons();


 SettingsView({super.key, required this.objectBox});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: Color.fromRGBO(23, 23, 41, 0.8),
          ),
          child: Column(
            children: [
              const Gap(10),
              settingsCard.pricingCard(context,controller),
             const Gap(10),
             settingsCard.goalCard(context,controller),
              const Gap(10),

            ],
          ),
        ),
      ));
  }
}
