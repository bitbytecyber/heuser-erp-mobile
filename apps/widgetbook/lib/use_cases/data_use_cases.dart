import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as wb;

Widget _page(Widget child) => Padding(
  padding: HSpace.page,
  child: SingleChildScrollView(child: child),
);

const _stages = [
  HStage(key: 'received', label: 'Received'),
  HStage(key: 'under_review', label: 'Under review'),
  HStage(key: 'interview_scheduled', label: 'Interview booked'),
  HStage(key: 'interviewed', label: 'Interviewed'),
  HStage(key: 'offered', label: 'Offer'),
  HStage(key: 'financial_verification', label: 'Payment'),
  HStage(key: 'enrolled', label: 'Enrolled'),
];

@wb.UseCase(name: 'Stage bar', type: HStageBar)
Widget stageBar(BuildContext context) {
  final i = context.knobs.int.slider(
    label: 'Current index (-1 ended)',
    initialValue: 2,
    min: -1,
    max: 7,
  );
  return _page(HStageBar(stages: _stages, currentIndex: i));
}

@wb.UseCase(name: 'Split bar', type: HSplitBar)
Widget splitBar(BuildContext context) {
  final left = context.knobs.int.slider(
    label: 'Left',
    initialValue: 173,
    max: 1400,
  );
  return _page(
    HSplitBar(
      semanticsLabel: 'Where students stand',
      total: 1415,
      parts: [
        const HSplitPart(value: 1204, tone: HTone.success),
        HSplitPart(value: left, tone: HTone.info),
        const HSplitPart(value: 38, tone: HTone.danger),
      ],
    ),
  );
}

@wb.UseCase(name: 'Timeline', type: HTimeline)
Widget timeline(BuildContext context) => _page(
  const HTimeline(
    entries: [
      HTimelineEntry(
        title: 'Interview booked',
        timestamp: 'Today, 10:12',
        icon: HIcons.calendar,
        tone: HTone.brand,
      ),
      HTimelineEntry(
        title: 'Documents approved',
        timestamp: 'Yesterday',
        icon: HIcons.checkCircle,
        tone: HTone.success,
      ),
      HTimelineEntry(title: 'Application received', timestamp: '1 Oct'),
    ],
  ),
);

@wb.UseCase(name: 'List tiles', type: HListTile)
Widget listTiles(BuildContext context) => _page(
  HCard(
    padding: EdgeInsets.zero,
    child: Column(
      children: [
        HListTile(
          icon: HIcons.calendar,
          title: 'Interview',
          subtitle: 'Pick a time',
          onTap: () {},
        ),
        const HDivider(indent: HSpace.x4),
        HListTile(
          icon: HIcons.file,
          tone: HTone.success,
          title: 'Documents',
          trailing: const HStatusPill('Done', tone: HTone.success),
          onTap: () {},
        ),
        const HDivider(indent: HSpace.x4),
        const HListTile(
          icon: HIcons.payment,
          tone: HTone.neutral,
          title: 'Payment',
          subtitle: 'Locked',
          enabled: false,
        ),
      ],
    ),
  ),
);

@wb.UseCase(name: 'Key-value and fees', type: HKeyValue)
Widget keyValue(BuildContext context) => _page(
  const Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      HCard(
        child: HKeyValueGroup(
          title: 'About you',
          children: [
            HKeyValue(label: 'Full name', value: 'Ayesha Khan'),
            HKeyValue(label: 'Date of birth', value: '14 Mar 2010'),
            HKeyValue(label: 'Religion', value: ''),
          ],
        ),
      ),
      HSpace.gap4,
      HCard(
        child: HFeeTable(
          rows: [
            HFeeRow(label: 'Admission fee', amount: 'PKR 25,000'),
            HFeeRow(
              label: 'Security deposit',
              amount: 'PKR 50,000',
              note: 'refundable',
            ),
            HFeeRow(
              label: 'Academic scholarship',
              amount: '− 25 %',
              tone: HTextTone.success,
            ),
          ],
          total: 'PKR 75,000',
        ),
      ),
    ],
  ),
);

@wb.UseCase(name: 'Avatar', type: HAvatar)
Widget avatar(BuildContext context) => _page(
  const Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      HAvatar(name: 'Ayesha Khan', size: HAvatarSize.sm),
      HAvatar(name: 'Ayesha Khan'),
      HAvatar(name: 'Hussham', size: HAvatarSize.lg),
      HAvatar(name: '', size: HAvatarSize.xl),
    ],
  ),
);

@wb.UseCase(name: 'Type scale', type: HText)
Widget typeScale(BuildContext context) => _page(
  Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final s in HTextStyle.values) ...[
        HText('${s.name} — Where learning knows no limits', style: s),
        HSpace.gap2,
      ],
    ],
  ),
);

@wb.UseCase(name: 'Colour roles', type: HColorScheme)
Widget colours(BuildContext context) {
  final roles = context.h.colors.toMap();
  return _page(
    Wrap(
      spacing: HSpace.x2,
      runSpacing: HSpace.x2,
      children: [
        for (final e in roles.entries)
          SizedBox(
            width: 100,
            child: Column(
              children: [
                Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: e.value,
                    borderRadius: HRadius.smAll,
                    border: Border.all(color: context.h.colors.outlineSoft),
                  ),
                ),
                HSpace.gap1,
                HText(
                  e.key,
                  style: HTextStyle.labelSm,
                  tone: HTextTone.secondary,
                  maxLines: 1,
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

@wb.UseCase(name: 'Barcode (ID card)', type: HBarcode)
Widget barcode(BuildContext context) => _page(
  HBarcode(
    svg: [
      '<svg xmlns="http://www.w3.org/2000/svg" width="40mm" height="17mm">',
      '<rect width="100%" height="100%" style="fill:white"/>',
      '<rect x="2mm" y="1mm" width="0.4mm" height="15mm" style="fill:black"/>',
      '<rect x="4mm" y="1mm" width="0.6mm" height="15mm" style="fill:black"/>',
      '<rect x="37mm" y="1mm" width="0.6mm" height="15mm" style="fill:black"/>',
      '</svg>',
    ].join(),
    value: 'HEU-5HTQKW4S',
  ),
);

@wb.UseCase(name: 'Photo viewer', type: HPhotoViewer)
Widget photoViewer(BuildContext context) {
  final count = context.knobs.int.slider(
    label: 'Photos',
    initialValue: 5,
    min: 1,
    max: 12,
  );
  final captions = context.knobs.boolean(label: 'Captions', initialValue: true);
  return SizedBox(
    height: 560,
    child: HPhotoViewer(
      count: count,
      itemBuilder: (context, i) => AspectRatio(
        aspectRatio: i.isEven ? 3 / 2 : 2 / 3,
        child: ColoredBox(
          color: i.isEven
              ? context.h.colors.brandSoft
              : context.h.colors.accentSoft,
        ),
      ),
      closeLabel: 'Close',
      counterLabel: (p, n) => '$p of $n',
      captionOf: (i) => captions
          ? 'Photo ${i + 1}: the college team at the debating final'
          : null,
      actions: [
        HPhotoAction(
          icon: HIcons.download,
          label: 'Download',
          onPressed: (_) {},
        ),
      ],
    ),
  );
}
