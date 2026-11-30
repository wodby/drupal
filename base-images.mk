# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/drupal-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:c944b3e733ce9064121ed44514d856e0189f722b0f739727ad9aadfa26e51c92
BASE_IMAGE_DIGEST_8.2-r24 := sha256:360a62c4e61f9c33ef5e5bc2f1c39df6b67c79ec1db7c0a0a6121756aecbca55
BASE_IMAGE_DIGEST_8.3 := sha256:b65e05dbcd8fda8d75a73a69731d4e63391dca053eb28a050b6e141faae4fe0d
BASE_IMAGE_DIGEST_8.3-r24 := sha256:6a1a32aa04d43537324fde239c813e00b31c8d70d61da199806855fdd5d446b5
BASE_IMAGE_DIGEST_8.4 := sha256:6156cd2051be0dd6969b94e878f01c741e6f2a670767d0d5a61c7832b6aa470a
BASE_IMAGE_DIGEST_8.4-r24 := sha256:423d2f511a57d986ff1c5f3d081d58a1f8f5a8f0255a9f80f0a2ed4ac185d078
BASE_IMAGE_DIGEST_8.5 := sha256:f319a8d61adb9e5262aff1e5c0672fd156de37cddbeb5beae4a012a0adb196d0
BASE_IMAGE_DIGEST_8.5-r24 := sha256:0004df947fd8149bc7a616fbe73de3d2ca32ab0c68e50c741b8f41c55135d302

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
