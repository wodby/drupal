# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:792f574d0835b48adca4b01dc9f03dd185fdc20cf4cff4cf1610e1b376295cbd
BASE_IMAGE_DIGEST_8.2-r27 := sha256:7ab5aa692cd8569806a9848259f812b2b9263a29c91bee8780b9e4d01cb0c395
BASE_IMAGE_DIGEST_8.3 := sha256:634b5905c3e1e0e79cacc5c7615238ed987e58b3938e9366339ba72f1c2b7dec
BASE_IMAGE_DIGEST_8.3-r27 := sha256:8de9ea51f190df010bae6de33055ee31726d72a13ceb63cbc4541f23c40c0992
BASE_IMAGE_DIGEST_8.4 := sha256:364ba0412fb7bfc8ca7933f7c254a05c335a9a8a71361de8894c8b6d21942198
BASE_IMAGE_DIGEST_8.4-r27 := sha256:22c9fa1d86c8194a25ece4cb1c3d7072fd1db2601e365a0580644ee92f5a57fc
BASE_IMAGE_DIGEST_8.5 := sha256:42f6b5c8f9c6958c79d8df0d7209bf45cd200fff79d9d13c2fd58ea221aabde6
BASE_IMAGE_DIGEST_8.5-r27 := sha256:139ea46c9d85a802adde5fcb0a00d146f3d3b0160196c2f358a7cb2aca75c94b

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
