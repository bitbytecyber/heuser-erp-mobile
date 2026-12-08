import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as wb;

// The iOS-engine components. Each is Cupertino behaviour in the H theme; the
// "leak check" page puts every engine widget on one screen so a stray iOS
// system colour shows up immediately when switching presets.

@wb.UseCase(name: 'Large title page', type: HLargeTitleScaffold)
Widget largeTitle(BuildContext context) => HLargeTitleScaffold(
  title: 'Applications',
  showBack: false,
  onRefresh: () => Future<void>.delayed(const Duration(seconds: 1)),
  actions: [
    HIconButton(icon: HIcons.add, semanticsLabel: 'Start', onPressed: () {}),
  ],
  children: [
    for (var i = 1; i <= 12; i++) ...[
      HCard(
        onTap: () {},
        child: HText('Application $i', style: HTextStyle.titleMd),
      ),
      HSpace.gap3,
    ],
  ],
);

@wb.UseCase(name: 'Grouped sections', type: HListSection)
Widget groupedSections(BuildContext context) => HLargeTitleScaffold(
  title: 'Profile',
  showBack: false,
  grouped: true,
  padding: EdgeInsets.zero,
  children: [
    HListSection(
      header: 'Account',
      children: [
        HListTile(
          icon: HIcons.palette,
          title: 'Appearance',
          additionalInfo: 'System',
          onTap: () {},
        ),
        HListTile(
          icon: HIcons.lock,
          tone: HTone.neutral,
          title: 'Change password',
          onTap: () {},
        ),
      ],
    ),
    HListSection(
      header: 'Security',
      footer: 'Ask for Face ID when you come back to the app.',
      children: [
        HListRow(
          child: HSwitch(label: 'App lock', value: true, onChanged: (_) {}),
        ),
      ],
    ),
    HListSection(
      hasLeading: false,
      children: [
        HListTile(
          title: 'Sign out',
          destructive: true,
          showChevron: false,
          onTap: () {},
        ),
      ],
    ),
  ],
);

@wb.UseCase(name: 'Action sheet and context menu', type: HActionSheet)
Widget actionSheet(BuildContext context) => Padding(
  padding: HSpace.page,
  child: Builder(
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HButton.tonal(
          label: 'Open action sheet',
          onPressed: () => HActionSheet.show<int>(
            context,
            title: 'Add a file',
            actions: const [
              HSheetAction(
                label: 'Take a photo',
                value: 0,
                icon: HIcons.camera,
              ),
              HSheetAction(
                label: 'Photo library',
                value: 1,
                icon: HIcons.gallery,
              ),
              HSheetAction(
                label: 'Remove',
                value: 2,
                icon: HIcons.delete,
                destructive: true,
              ),
            ],
          ),
        ),
        HSpace.gap6,
        HContextMenu(
          actions: [
            HMenuAction(
              label: 'Open',
              icon: HIcons.chevronRight,
              onPressed: () {},
            ),
            HMenuAction(
              label: 'Withdraw',
              icon: HIcons.delete,
              destructive: true,
              onPressed: () {},
            ),
          ],
          child: HCard(
            onTap: () {},
            child: const HText(
              'Long-press this card',
              style: HTextStyle.titleMd,
            ),
          ),
        ),
      ],
    ),
  ),
);

@wb.UseCase(name: 'Leak check (all engines)', type: HPrivacyCover)
Widget leakCheck(BuildContext context) => Padding(
  padding: HSpace.page,
  child: SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HSwitch(label: 'Switch', value: true, onChanged: (_) {}),
        HSpace.gap4,
        HSegmented<int>(
          segments: const [
            HSegment(value: 0, label: 'AS'),
            HSegment(value: 1, label: 'A2'),
          ],
          value: 0,
          onChanged: (_) {},
        ),
        HSpace.gap4,
        HTabs(
          tabs: const [HTab('To do', badgeCount: 2), HTab('Documents')],
          index: 0,
          onChanged: (_) {},
        ),
        HSpace.gap4,
        const Center(child: HSpinner(size: 24)),
        HSpace.gap4,
        const HProgressBar(value: 0.6),
        HSpace.gap4,
        HListTile(icon: HIcons.calendar, title: 'List tile', onTap: () {}),
        HSpace.gap4,
        const SizedBox(
          height: 120,
          child: Stack(
            children: [
              HText('Behind the cover', style: HTextStyle.titleLg),
              Positioned.fill(child: HPrivacyCover(visible: true)),
            ],
          ),
        ),
      ],
    ),
  ),
);
