# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:8501ae6af9b9ea4b1225f237bb7634e52ee0bddbf3d33b114c165b3ac19755a4
BASE_IMAGE_DIGEST_8.2-r25 := sha256:2e57d04b73a01ae4f63cd58440449256e0697ba45b1f470d4c068c8d32363850
BASE_IMAGE_DIGEST_8.3 := sha256:999ae4a4c51d4cabc524ffa9eca4640a384f563d00baac11559f4fdc66bb4af1
BASE_IMAGE_DIGEST_8.3-r25 := sha256:6f08091905da79efdd6d0205946e811455f9370a45b44bc10e00851ca2efc929
BASE_IMAGE_DIGEST_8.4 := sha256:3c1b26707e720288dc91cb621be59a0c2c623bc3a0a2f454a5b48c9c667c53fd
BASE_IMAGE_DIGEST_8.4-r25 := sha256:7ef4ba163632ffc098dbf320381b00e212465beb26cdfd46394b64fcf40b2980
BASE_IMAGE_DIGEST_8.5 := sha256:4ab9bfb6f1b31bc5c1c0bab3a34bd916ca4b81c7d0a1b9b72d6545e479f3ccf6
BASE_IMAGE_DIGEST_8.5-r25 := sha256:42d5a7ae96140f0956ce29427dc78a03eb08af004fc7a1306829f8e002d54e1c

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
