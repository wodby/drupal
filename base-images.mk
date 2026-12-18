# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:bc63ef8aa70d3a6d3564bfaa3f43869362d39ae4cd1cc869dca6fe4b14478cea
BASE_IMAGE_DIGEST_8.2-r27 := sha256:7ab5aa692cd8569806a9848259f812b2b9263a29c91bee8780b9e4d01cb0c395
BASE_IMAGE_DIGEST_8.3 := sha256:35025ca009c68f51b528bc8ea082d0a658122a2f06a10db6c2f9a5d19ac391f7
BASE_IMAGE_DIGEST_8.3-r27 := sha256:8de9ea51f190df010bae6de33055ee31726d72a13ceb63cbc4541f23c40c0992
BASE_IMAGE_DIGEST_8.4 := sha256:55758e78b1be2d1ca499245eaf258f2f8cdcbcbff281028eb340c772d4ba339b
BASE_IMAGE_DIGEST_8.4-r27 := sha256:22c9fa1d86c8194a25ece4cb1c3d7072fd1db2601e365a0580644ee92f5a57fc
BASE_IMAGE_DIGEST_8.5 := sha256:a259bc92b2d11674506529a44fe06304c05249b098a78b56209e205380b760db
BASE_IMAGE_DIGEST_8.5-r27 := sha256:139ea46c9d85a802adde5fcb0a00d146f3d3b0160196c2f358a7cb2aca75c94b

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
