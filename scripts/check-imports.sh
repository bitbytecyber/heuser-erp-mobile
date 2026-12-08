#!/bin/sh
# Theme rule (.claude/rules/theme-rules.md): Material is not used anywhere.
# Cupertino is the invisible engine, confined to the design system; screens,
# blocs and app code never import it, so nothing can look like stock iOS.
#
# Cupertino is allowed only in:
#   packages/heuser_ds/lib/src/theme/bridge/**
#   packages/heuser_ds/lib/src/components/**
#   packages/heuser_ds/lib/src/foundation/**
#   lib/app/app.dart
set -e
# Material is not used at all: no file may import it, not even the DS.
material=$(grep -rlE "package:flutter/material\.dart|package:material_ui/" \
  lib apps/widgetbook/lib packages/heuser_ds/lib test packages/heuser_ds/test 2>/dev/null || true)
if [ -n "$material" ]; then
  echo "check-imports: Material imported (the app is Cupertino + widgets only):"
  printf '  %s\n' $material
  exit 1
fi
violations=$(grep -rlE "package:flutter/cupertino\.dart|package:cupertino_ui/" \
  lib apps/widgetbook/lib packages/heuser_ds/lib 2>/dev/null \
  | grep -vE '^packages/heuser_ds/lib/src/(theme/bridge|components|foundation)/' \
  | grep -vE '^lib/app/app\.dart$' || true)
if [ -n "$violations" ]; then
  echo "check-imports: Cupertino imported outside the design system:"
  printf '  %s\n' $violations
  echo "Use heuser_ds components and context.h tokens instead."
  exit 1
fi
echo "check-imports: ok"

# Cupertino is an engine, not a style: its widgets default to iOS system blue
# and greys. Every Cupertino widget in the DS is given explicit h.colors, so
# CupertinoColors / CupertinoDynamicColor must never appear.
leaks=$(grep -rlE "CupertinoColors\.|CupertinoDynamicColor" \
  lib apps/widgetbook/lib packages/heuser_ds/lib 2>/dev/null || true)
if [ -n "$leaks" ]; then
  echo "check-imports: iOS system colours used (theme with h.colors instead):"
  printf '  %s\n' $leaks
  exit 1
fi
echo "check-imports: no Cupertino system colours"

# Layers (.claude/rules/architecture-rules.md): code several portals show lives
# in lib/shared and never imports a feature. The portal features (student,
# parent, teacher) are closed: no other feature reaches into their data or
# presentation (staff_portal, the Staff portal, included); they share through
# lib/shared or a domain interface. The
# staff features several portals compose (counselling, staff_self,
# announcements, admissions_office) are closed the same way: only the app
# layer (lib/app) wires them in.
shared_leaks=$(grep -rlE "package:heuser_erp_mobile/features/" lib/shared 2>/dev/null || true)
if [ -n "$shared_leaks" ]; then
  echo "check-imports: lib/shared imports a feature (shared code sits below features):"
  printf '  %s\n' $shared_leaks
  exit 1
fi
portal_leaks=""
for portal in student parent teacher staff_portal counselling staff_self announcements admissions_office; do
  hits=$(grep -rlE "package:heuser_erp_mobile/features/$portal/(data|presentation)/" lib/features lib/shared 2>/dev/null \
    | grep -v "^lib/features/$portal/" || true)
  portal_leaks="$portal_leaks $hits"
done
if [ -n "$(echo $portal_leaks)" ]; then
  echo "check-imports: another feature reaches into a portal's data/presentation (use lib/shared or its domain):"
  printf '  %s\n' $portal_leaks
  exit 1
fi
# A portal feature never knows the staff features it is composed with: the
# router passes their rows in (TeacherMeLinks.more), so the Staff portal can
# compose the same features without the teacher feature in the way.
staff_leaks=$(grep -rlE "package:heuser_erp_mobile/features/(counselling|staff_self|announcements|admissions_office)/" lib/features/teacher lib/features/staff_portal lib/features/student lib/features/parent 2>/dev/null || true)
if [ -n "$staff_leaks" ]; then
  echo "check-imports: a portal feature imports a staff feature (compose it in lib/app/router):"
  printf '  %s\n' $staff_leaks
  exit 1
fi
echo "check-imports: layers ok"
