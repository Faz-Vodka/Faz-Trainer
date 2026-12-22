# D4 Trainer 2.6 · Build 40

[Indonesian release notes](CHANGELOG-ID.md) · [Build instructions](README.md) · [Integration](HOST.md)

## Changes since 2.5.1 build 40

- Separate Graphics Preset from manual graphics and texture quality. Restore saved manual values when returning to Custom. Migrate Auto, Power Saver and Balanced preferences.
- Provide Auto plus seven fixed profiles, from Endurance to Maximum. Estimate the best fit before play using available memory, hardware hints, display size, cached benchmark results and previous mod detection.
- Recommend a resolution for each preset. Retain manual overrides. Keep the frame limit, V-Sync and Low Memory Mode independent. Flag explicit launch command overrides.
- Move resolution controls and Low Memory Mode into Graphics. Add separate launcher language and music controls. Release playback resources when muted.
- Monitor low memory headroom and return unused pages earlier. Include available RAM and the Android threshold in diagnostic summaries.
- Set versionName to 2.6 and retain versionCode 40. The official release uses a newer build stamp.

## Source package

The archive includes the trainer Java, C++ and Smali sources, desktop checks, build tools and a six-class launcher delta. A compatible host is required for integration. See [HOST.md](HOST.md) for baseline requirements.

Copyright (c) 2026 D4 Trainer contributors. SPDX-License-Identifier: GPL-3.0-only
