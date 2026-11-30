FROM quay.io/fedora-ostree-desktops/silverblue:45@sha256:2c29c4c3dc8fcdfe21a40bdd71f71dcac596da40bb5a4a158f58651bd2cbf833

RUN --mount=type=tmpfs,target=/run \
    --mount=type=tmpfs,target=/tmp \
    --mount=type=tmpfs,target=/var \
    <<EOF
set -xeuo pipefail

dnf -y remove firefox
dnf -y swap ptyxis gnome-console

dnf clean all
EOF

LABEL containers.bootc 1
LABEL ostree.bootable 1

RUN bootc container lint --fatal-warnings
