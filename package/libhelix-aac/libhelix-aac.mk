LIBHELIX_AAC_VERSION = 2.4.2
LIBHELIX_AAC_SITE = $(call github,earlephilhower,ESP8266Audio,$(LIBHELIX_AAC_VERSION))
LIBHELIX_AAC_LICENSE = RPSL-1.0
LIBHELIX_AAC_LICENSE_FILES = src/libhelix-mp3/LICENSE.txt src/libhelix-mp3/RPSL.txt

LIBHELIX_AAC_INSTALL_STAGING = YES
LIBHELIX_AAC_INSTALL_TARGET = YES

LIBHELIX_AAC_SRC_DIR = src/libhelix-aac
LIBHELIX_AAC_SO_NAME = libhelix-aac.so

# `set -e` is load-bearing. The compile step is a $(foreach ...) whose commands
# are joined by ";", so without it a source that fails to compile does not stop
# the loop -- and the link below is "-shared" over whatever .o files happen to
# exist, which permits undefined symbols. The package then builds green and
# installs a library that dies at first use:
#
#   rwd: symbol lookup error: /lib/libhelix-aac.so: undefined symbol: UncoupleSBRNoise
#
# That is what shipped on ARM until 0004-assembly-h-build-on-arm.patch: 15 of
# the 28 sources hit "#error Unsupported platform in assembly.h" and the
# resulting .so had 13 objects in it. Fail at build time instead.
define LIBHELIX_AAC_BUILD_CMDS
	set -e; $(foreach src,$(wildcard $(@D)/$(LIBHELIX_AAC_SRC_DIR)/*.c), \
		$(TARGET_CC) $(TARGET_CFLAGS) -I$(@D)/$(LIBHELIX_AAC_SRC_DIR) -fPIC -DUSE_DEFAULT_STDLIB -c $(src) -o $(patsubst %.c, %.o, $(src));)
	find $(@D)/$(LIBHELIX_AAC_SRC_DIR) -type f -name '*.o' | xargs $(TARGET_CC) $(TARGET_LDFLAGS) -shared -o $(@D)/$(LIBHELIX_AAC_SO_NAME)
endef

define LIBHELIX_AAC_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/$(LIBHELIX_AAC_SO_NAME) $(TARGET_DIR)/usr/lib/$(LIBHELIX_AAC_SO_NAME)
endef

define LIBHELIX_AAC_INSTALL_STAGING_CMDS
	$(INSTALL) -D -m 0755 $(@D)/$(LIBHELIX_AAC_SO_NAME) $(STAGING_DIR)/usr/lib/$(LIBHELIX_AAC_SO_NAME)
	find $(@D)/$(LIBHELIX_AAC_SRC_DIR) -type f -name '*.h' -exec $(INSTALL) -D -m 0644 {} $(STAGING_DIR)/usr/include/ \;
endef

$(eval $(generic-package))
