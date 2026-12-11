# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:b7163226b24428f2d9eb0ab9b8f99d87a30f9a8b482de7ea2fda2fb890ed60c7
BASE_IMAGE_DIGEST_8.2-r26 := sha256:c1149916f579a52e749eba3c3bfa5793fecb06589e54b6795597adbfeced8bfb
BASE_IMAGE_DIGEST_8.3 := sha256:02104d5d03dd6bb1aa9f3be29cf1f57003273bbf4747d8165fcf0ea2608eaabd
BASE_IMAGE_DIGEST_8.3-r26 := sha256:0a1ca0cd1f10158d120379d6fbc049b07a278712eb9e6e7d469d005d66b37dee
BASE_IMAGE_DIGEST_8.4 := sha256:ced3185b3646d47c2e618cc2ec62f3f700cd3a09dfaa588f91a7f16e4b5bc5eb
BASE_IMAGE_DIGEST_8.4-r26 := sha256:c24da39e2aa71f989bfa9431f3ef1b6d168e9492d1965c498a67b77b4d817e0f
BASE_IMAGE_DIGEST_8.5 := sha256:e3c7e7a858cfddb24c463b4bbf08af5bd8dda7ed8c5ba1630bb0078ae2767ad7
BASE_IMAGE_DIGEST_8.5-r26 := sha256:d74c4d98c1b20783eb4104f3ea168e212a1c02b1e2a1382528985c32cc3cfeb8

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
