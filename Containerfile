FROM quay.io/fedora-ostree-desktops/silverblue:45@sha256:dfbcc543862c4067042995c8e64d7b6269f666e8ea7456a58e84bdfead73c78b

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
