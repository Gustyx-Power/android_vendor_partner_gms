#
# SPDX-FileCopyrightText: 2026 Gustyx-Power
# SPDX-License-Identifier: Apache-2.0
#

# vendor/lineage/config/partner_gms.mk inherits this file when WITH_GMS is true.
# TARGET_ARCH comes from the board makefile, which runs after product configuration,
# so the MindTheGapps architecture has to be named here.
MINDTHEGAPPS_ARCH ?= arm64

$(call inherit-product, vendor/gapps/$(MINDTHEGAPPS_ARCH)/$(MINDTHEGAPPS_ARCH)-vendor.mk)
