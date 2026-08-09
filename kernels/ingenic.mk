# Which kernels Ingenic SoCs run.
#
# Not a SoC property, which is why this is not in soc/: a family runs two or
# three kernels, and which branch it takes is mostly decided by the
# architecture rather than the family.
#
# Three tiers, consulted most specific first: a family that differs, then the
# architecture's branch for that version, then a branch every family shares.

KERNEL_SITE := https://github.com/gtxaspec/thingino-linux

# What a board gets when its defconfig does not ask for a version.
KERNEL_DEFAULT_xburst1 := 3.10.14
KERNEL_DEFAULT_xburst2 := 4.4.94

# One branch for every family, whatever the architecture.
KERNEL_BRANCH_7.1-rc1 := ingenic-7.1-rc1

# Per architecture. ingenic-t31 covers all of xburst1; it is not a t31 branch.
KERNEL_BRANCH_xburst1_3.10.14 := ingenic-t31
KERNEL_BRANCH_xburst1_4.4.94  := ingenic-t31-4.4.94

# Families that do not take the architecture's branch.
KERNEL_BRANCH_t23_4.4.94  := ingenic-t23-4.4.94
KERNEL_HASH_t23_4.4.94    := b8a1f1ed22272b844fd423871f4aca16e8b779ff
KERNEL_BRANCH_t32_3.10.14 := ingenic-t32
KERNEL_BRANCH_t32_4.4.94  := ingenic-t32-4.4.94
KERNEL_BRANCH_t41_3.10.14 := ingenic-t41-3.10.14

# xburst2 shares no branch at 4.4: every family has its own.
KERNEL_BRANCH_a1_4.4.94  := ingenic-a1
KERNEL_BRANCH_t40_4.4.94 := ingenic-t40
KERNEL_BRANCH_t41_4.4.94 := ingenic-t41-4.4.94
