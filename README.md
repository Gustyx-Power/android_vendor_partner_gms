# vendor/partner_gms

Adds MindTheGapps to a LineageOS build through the `WITH_GMS` hook in
`vendor/lineage/config/partner_gms.mk`, without changing the device tree.

## Setup

Sync both repositories with a local manifest:

```xml
<remote name="mindthegapps" fetch="https://github.com/MindTheGapps" />
<project path="vendor/gapps" name="vendor_gapps" remote="mindthegapps" revision="cinnamonbun" />
<project path="vendor/partner_gms" name="android_vendor_partner_gms" remote="<this remote>" revision="lineage-24.0" />
```

`cinnamonbun` is the MindTheGapps branch for Android 17 (LineageOS 24).

## Build

Export `WITH_GMS=true` before building. `MINDTHEGAPPS_ARCH` defaults to `arm64`;
set it to `arm` for 32-bit devices.

`WITH_GMS` also drops LineageOS's reserved free space on the product partition
(`vendor/lineage/config/BoardConfigReservedSize.mk`).

## Notes

- Google apps have to be present at first boot. Switching an existing install
  from a build without them needs a factory reset.
- The Google apps are proprietary. Builds that include them are for personal use
  and must not be redistributed.
