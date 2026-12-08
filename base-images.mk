# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:e8a9464a2879a8a2022b95c5354b9890316bdaf057899fb3eebfa1272901edbc
BASE_IMAGE_DIGEST_8.2-r24 := sha256:360a62c4e61f9c33ef5e5bc2f1c39df6b67c79ec1db7c0a0a6121756aecbca55
BASE_IMAGE_DIGEST_8.3 := sha256:9f76ee399ec2fa62701ce4e4b6967e8c46f90bdddf5e70548d9b659a1cff2542
BASE_IMAGE_DIGEST_8.3-r24 := sha256:6a1a32aa04d43537324fde239c813e00b31c8d70d61da199806855fdd5d446b5
BASE_IMAGE_DIGEST_8.4 := sha256:af329cbd73e6d93ce4644016a82f7a9b162b6d6c032888b94176a7faad690194
BASE_IMAGE_DIGEST_8.4-r24 := sha256:423d2f511a57d986ff1c5f3d081d58a1f8f5a8f0255a9f80f0a2ed4ac185d078
BASE_IMAGE_DIGEST_8.5 := sha256:b80110ac2cb6a825ace89ee9ff007286ed02739272ab5b165755a606691b283f
BASE_IMAGE_DIGEST_8.5-r24 := sha256:0004df947fd8149bc7a616fbe73de3d2ca32ab0c68e50c741b8f41c55135d302

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
