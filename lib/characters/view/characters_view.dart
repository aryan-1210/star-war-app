import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:star_wars_app/characters/controller/characters_controller.dart';
import 'package:star_wars_app/helper/colors.dart';
import 'package:star_wars_app/helper/constants_string/constant_string.dart';
import 'package:star_wars_app/helper/text_style/text_style.dart';
import '../../models/character.dart';

class CharacterView extends GetView<CharacterController> {
  const CharacterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.rocket_launch, color: AppColor.BLUE),
            SizedBox(width: 8),
            Text(
              AppString.STAR_WARS_CHARACTERS,
             style: CommonTextStyle.W700_20_BLUE,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: controller.refreshData,
            tooltip: 'Refresh Data',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isError.value && controller.characters.isEmpty) {
          return _ErrorView(
            message: controller.errorMessage.value,
            onRetry: controller.refreshData,
          );
        }

        if (controller.isLoading.value && controller.characters.isEmpty) {
          return const _LoadingView();
        }

        return RefreshIndicator(
          onRefresh: controller.refreshData,
          color: AppColor.BLUE,
          child: GridView.builder(
            controller: controller.scrollController,
            padding: const EdgeInsets.all(20),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: _getResponsiveColumns(context),
              childAspectRatio: 0.78,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            itemCount: controller.characters.length + (controller.isLoading.value ? 1 : 0),
            itemBuilder: (context, index) {

              if (index == controller.characters.length) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                    child: SizedBox(
                      width: 48,
                      height: 48,
                      child: CircularProgressIndicator(
                        color: AppColor.BLUE,
                        strokeWidth: 4,
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                  ),
                );
              }

              final character = controller.characters[index];
              return _CharacterCard(character: character);
            },
          ),
        );
      }),
    );
  }

  int _getResponsiveColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 2;
    if (width < 900) return 3;
    return 4;
  }
}


class _CharacterCard extends StatelessWidget {
  final Character character;

  const _CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.dialog(
        _CharacterDetailModal(character: character),
        barrierColor: AppColor.BLACK.withOpacity(0.85),
        transitionDuration: const Duration(milliseconds: 350),
        transitionCurve: Curves.easeOutCubic,
      ),
      borderRadius: BorderRadius.circular(20),
      splashColor: AppColor.BLUE.withOpacity(0.3),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            Container(
              height: 128,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColor.BLUE, AppColor.GREY],
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.person_3_rounded,
                  size: 72,
                  color: AppColor.BLACK,
                ),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(7, 5, 7, 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      character.name,
                      style: CommonTextStyle.w700_13_WHITE.copyWith(
                        letterSpacing: 0.1,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.movie_outlined,
                          size: 15,
                          color: AppColor.BLUE,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${character.filmCount} Film${character.films.length != 1 ? 's' : ''}',
                          style: CommonTextStyle.w500_13_LIGHT_GREY,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CharacterDetailModal extends StatelessWidget {
  final Character character;

  const _CharacterDetailModal({required this.character});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd-MM-yyyy').format(character.createdAt);

    return Dialog(
      backgroundColor: AppColor.LIGHT_BLACK,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 460),
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColor.BLUE.withOpacity(0.95), Colors.transparent],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  character.name,
                  style: CommonTextStyle.w900_28_BLACK.copyWith(
                  letterSpacing: 1,
                ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 28),
            _InfoTile(icon: Icons.straighten, label: 'HEIGHT', value: '${character.heightMeters.toStringAsFixed(2)} m'),
            _InfoTile(icon: Icons.scale, label: 'MASS', value: '${character.massKg} kg'),
            _InfoTile(icon: Icons.cake, label: 'BIRTH YEAR', value: character.birthYear),
            _InfoTile(icon: Icons.movie_creation, label: 'FILMS', value: character.filmCount),
            _InfoTile(icon: Icons.calendar_today, label: 'ADDED', value: formattedDate),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.BLUE,
                  foregroundColor: AppColor.BLACK,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 6,
                ),
                child: const Text(
                  AppString.CLOSE_PORTAL,
                  style: CommonTextStyle.w700_16_BLACK,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColor.BLUE.withOpacity(0.4),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColor.BLUE, size: 22),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: CommonTextStyle.w600_13_LIGHT_GREY
                ),
                Text(
                  value,
                  style: CommonTextStyle.w500_18_WHITE,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 72,
            height: 72,
            child: CircularProgressIndicator(
              color: AppColor.BLUE,
              strokeWidth: 4,
              strokeCap: StrokeCap.round,
            ),
          ),
          SizedBox(height: 8),
          Text(
            AppString.FETCHING_FROM_THE_SERVER,
            style: CommonTextStyle.w700_15_LIGHT_WHITE,
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.signal_wifi_off_rounded,
              size: 92,
              color: AppColor.RED,
            ),
            const SizedBox(height: 24),
            const Text(
              AppString.THE_FORCE_IS_WEAK,
              style: CommonTextStyle.w800_20_RED_ERROR,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: CommonTextStyle.w500_13_LIGHT_GREY,
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('RECONNECT'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.BLUE,
                foregroundColor: AppColor.BLACK,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                textStyle: CommonTextStyle.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}