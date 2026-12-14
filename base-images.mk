# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:792f574d0835b48adca4b01dc9f03dd185fdc20cf4cff4cf1610e1b376295cbd
BASE_IMAGE_DIGEST_8.2-r26 := sha256:c1149916f579a52e749eba3c3bfa5793fecb06589e54b6795597adbfeced8bfb
BASE_IMAGE_DIGEST_8.3 := sha256:634b5905c3e1e0e79cacc5c7615238ed987e58b3938e9366339ba72f1c2b7dec
BASE_IMAGE_DIGEST_8.3-r26 := sha256:0a1ca0cd1f10158d120379d6fbc049b07a278712eb9e6e7d469d005d66b37dee
BASE_IMAGE_DIGEST_8.4 := sha256:364ba0412fb7bfc8ca7933f7c254a05c335a9a8a71361de8894c8b6d21942198
BASE_IMAGE_DIGEST_8.4-r26 := sha256:c24da39e2aa71f989bfa9431f3ef1b6d168e9492d1965c498a67b77b4d817e0f
BASE_IMAGE_DIGEST_8.5 := sha256:42f6b5c8f9c6958c79d8df0d7209bf45cd200fff79d9d13c2fd58ea221aabde6
BASE_IMAGE_DIGEST_8.5-r26 := sha256:d74c4d98c1b20783eb4104f3ea168e212a1c02b1e2a1382528985c32cc3cfeb8

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
