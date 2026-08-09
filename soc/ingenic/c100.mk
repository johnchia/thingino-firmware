# Ingenic C100. Included for every board; the filter
# below is what limits it to this family's models.
#
# A t31 part, but a family of its own: it runs 4.4 only, which is the condition
# the old lookup tested for. With no second case left there is nothing to test.
ifneq ($(filter $(SOC_MODEL),c100),)

SOC_FAMILY    := c100
SOC_ARCH      := xburst1
SOC_UBOOT_BIN := u-boot-with-tpl-lzma.bin

KERNEL_VERSION       := 3.10.14
KERNEL_BRANCH        := ingenic-t31
KERNEL_BRANCH_4.4.94 := ingenic-t31-4.4.94

SOC_RAM_MB        := 128
SOC_UBOOT_NOR     := isvp_t31a_sfcnor
SOC_UBOOT_NAND    := isvp_t31a_sfcnand
SOC_UBOOT_VARIANT := c100

endif
