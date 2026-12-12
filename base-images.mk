# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:6a7a173765454faf4170885abbced9ec211c12fba45a14ec39b0aecd222e2147
BASE_IMAGE_DIGEST_8.2-r26 := sha256:c1149916f579a52e749eba3c3bfa5793fecb06589e54b6795597adbfeced8bfb
BASE_IMAGE_DIGEST_8.3 := sha256:26fd8736b299ea46a1e8f03c47fc6c6db2c6b068e0aac9e9a05db1756ff1a0d5
BASE_IMAGE_DIGEST_8.3-r26 := sha256:0a1ca0cd1f10158d120379d6fbc049b07a278712eb9e6e7d469d005d66b37dee
BASE_IMAGE_DIGEST_8.4 := sha256:f6a9fe5772a2a6a529694a3b0c2e5d91ae606777645481487fe12ce5beaf278e
BASE_IMAGE_DIGEST_8.4-r26 := sha256:c24da39e2aa71f989bfa9431f3ef1b6d168e9492d1965c498a67b77b4d817e0f
BASE_IMAGE_DIGEST_8.5 := sha256:a5fc1550beb12cab7a9530bcc6c217809ad5e924d5be353b1e2d9167bbed7d81
BASE_IMAGE_DIGEST_8.5-r26 := sha256:d74c4d98c1b20783eb4104f3ea168e212a1c02b1e2a1382528985c32cc3cfeb8

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
