#!/bin/sh
# CHROME_PATH for scripts/pdf-kit.mjs on the anoni.net server: runs Chromium from the files of the image built from
# tools/pdf/Dockerfile (tools/pdf/export-rootfs.sh) instead of a browser installed on the host, and without Docker.
#
# pdf-kit.mjs passes a file:// URL and --print-to-pdf=<path>, both under the directory being built. MYSTERY_PDF_MOUNT
# names that directory; it is mounted at the same path, so the paths in the arguments work inside. Of the host, Chromium
# sees that directory and nothing else, and it has no network. tools/deploy-m6.sh sets both variables.
set -eu
dir=${MYSTERY_PDF_MOUNT:?set MYSTERY_PDF_MOUNT to the directory being built}
r=${MYSTERY_PDF_ROOTFS:?set MYSTERY_PDF_ROOTFS to the files exported by tools/pdf/export-rootfs.sh}
# bubblewrap is the sandbox: namespaces of its own, run by an unprivileged user
exec bwrap --unshare-all --die-with-parent --new-session --clearenv --setenv HOME /tmp --setenv PATH /usr/bin:/bin \
    --ro-bind "$r/usr" /usr --symlink usr/bin /bin --symlink usr/sbin /sbin --symlink usr/lib /lib --symlink usr/lib64 /lib64 \
    --ro-bind "$r/etc" /etc --proc /proc --dev /dev --tmpfs /tmp --bind "$dir" "$dir" \
    /usr/bin/chromium --no-sandbox --disable-dev-shm-usage --disable-crash-reporter "$@"
