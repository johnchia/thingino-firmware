# Ingenic T31 family. Included for every board; the filter
# below is what limits it to this family's models.
ifneq ($(filter $(SOC_MODEL),t31l t31lc t31n t31x t31a t31al t31zl t31zx),)

SOC_FAMILY    := t31
SOC_ARCH      := xburst1
SOC_UBOOT_BIN := u-boot-with-tpl-lzma.bin

KERNEL_VERSION       := 3.10.14
KERNEL_BRANCH        := ingenic-t31
KERNEL_BRANCH_4.4.94 := ingenic-t31-4.4.94

ifeq ($(SOC_MODEL),t31l)
SOC_RAM_MB        := 64
SOC_UBOOT_NOR     := isvp_t31l_sfcnor
SOC_UBOOT_NAND    := isvp_t31_sfcnand_lite
SOC_UBOOT_VARIANT := t31l
endif

ifeq ($(SOC_MODEL),t31lc)
SOC_RAM_MB        := 64
SOC_UBOOT_NOR     := isvp_t31lc_sfcnor
SOC_UBOOT_VARIANT := t31lc
endif

ifeq ($(SOC_MODEL),t31n)
SOC_RAM_MB     := 64
SOC_UBOOT_NOR  := isvp_t31n_sfcnor
SOC_UBOOT_NAND := isvp_t31_sfcnand
endif

ifeq ($(SOC_MODEL),t31x)
SOC_RAM_MB        := 128
SOC_UBOOT_NOR     := isvp_t31x_sfcnor
SOC_UBOOT_NAND    := isvp_t31_sfcnand_ddr128M
SOC_UBOOT_VARIANT := t31x
endif

ifeq ($(SOC_MODEL),t31a)
SOC_RAM_MB        := 128
SOC_UBOOT_NOR     := isvp_t31a_sfcnor
SOC_UBOOT_NAND    := isvp_t31a_sfcnand_ddr128M
SOC_UBOOT_VARIANT := t31a
endif

ifeq ($(SOC_MODEL),t31al)
SOC_RAM_MB        := 128
SOC_UBOOT_NOR     := isvp_t31x_sfcnor
SOC_UBOOT_NAND    := isvp_t31al_sfcnand_ddr128M
SOC_UBOOT_VARIANT := t31al
endif

ifeq ($(SOC_MODEL),t31zl)
SOC_RAM_MB     := 64
SOC_UBOOT_NOR  := isvp_t31n_sfcnor
SOC_UBOOT_NAND := isvp_t31_sfcnand_lite
endif

ifeq ($(SOC_MODEL),t31zx)
SOC_RAM_MB        := 128
SOC_UBOOT_NOR     := isvp_t31x_sfcnor
SOC_UBOOT_NAND    := isvp_t31_sfcnand_ddr128M
SOC_UBOOT_VARIANT := t31x
endif

endif
