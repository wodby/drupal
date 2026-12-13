# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:510716a1c680f3037677f5b32f92386d079544b7430fd97900fdda607b330da3
BASE_IMAGE_DIGEST_8.2-r26 := sha256:c1149916f579a52e749eba3c3bfa5793fecb06589e54b6795597adbfeced8bfb
BASE_IMAGE_DIGEST_8.3 := sha256:3556fdd18743e2d70464069b1a583f3f0bff11aef1825ac09f99f937b403ee0f
BASE_IMAGE_DIGEST_8.3-r26 := sha256:0a1ca0cd1f10158d120379d6fbc049b07a278712eb9e6e7d469d005d66b37dee
BASE_IMAGE_DIGEST_8.4 := sha256:f7ff2d21da3352b9ebacb342370980c234d5383c4751217fce22b59fca49cac2
BASE_IMAGE_DIGEST_8.4-r26 := sha256:c24da39e2aa71f989bfa9431f3ef1b6d168e9492d1965c498a67b77b4d817e0f
BASE_IMAGE_DIGEST_8.5 := sha256:2bb5e3a101e7d0cdfa40b99e180683d46172793835cf4734f93cfc59f7a092db
BASE_IMAGE_DIGEST_8.5-r26 := sha256:d74c4d98c1b20783eb4104f3ea168e212a1c02b1e2a1382528985c32cc3cfeb8

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
