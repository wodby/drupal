# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:630046b10f12eae427da7641bcd90a895109cdb01f0c9d399e6de5f897e34070
BASE_IMAGE_DIGEST_8.2-r27 := sha256:7ab5aa692cd8569806a9848259f812b2b9263a29c91bee8780b9e4d01cb0c395
BASE_IMAGE_DIGEST_8.3 := sha256:ab83d7a10543dd973c6b8582dc7e058c2ca722325fe3221a5dfc23cfed9ea803
BASE_IMAGE_DIGEST_8.3-r27 := sha256:8de9ea51f190df010bae6de33055ee31726d72a13ceb63cbc4541f23c40c0992
BASE_IMAGE_DIGEST_8.4 := sha256:909ff565fe78525795b1a7b99c1ad2bfcedd33e8048702e71a79d69ed8a89699
BASE_IMAGE_DIGEST_8.4-r27 := sha256:22c9fa1d86c8194a25ece4cb1c3d7072fd1db2601e365a0580644ee92f5a57fc
BASE_IMAGE_DIGEST_8.5 := sha256:7493efebb126bf83ed83bfcdef01319449ab2aabbb8271f7d3c59793e9b3d73a
BASE_IMAGE_DIGEST_8.5-r27 := sha256:139ea46c9d85a802adde5fcb0a00d146f3d3b0160196c2f358a7cb2aca75c94b

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
