# Ingenic-wide facts. No $(filter) and no family: the directory is the vendor,
# so everything here already applies to exactly the models it should.
#
# One kernel tree serves every family. Which branch of it a family takes is
# stated in that family's own file, because it varies; this does not.
KERNEL_SITE := https://github.com/gtxaspec/thingino-linux

# Version-keyed like the per-family branches, but 7.1 is a single branch shared
# by every family rather than one branch each, so it belongs here.
KERNEL_BRANCH_7.1-rc1 := ingenic-7.1-rc1
