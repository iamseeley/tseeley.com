key := "~/.ssh/site-tseeley"

# Build the last commit and publish it; uncommitted edits are never uploaded
deploy:
    #!/usr/bin/env bash
    set -euo pipefail
    rev=$(git rev-parse HEAD)
    out=$(nix build --no-link --print-out-paths "git+file://$PWD?rev=$rev")
    # nix sets every mtime to 1970, so compare contents rather than times;
    # macOS ships rsync 2.6.9, too old for --chmod
    nix shell nixpkgs#rsync --command rsync -rlcz --delete --chmod=D755,F644 -e "ssh -i {{key}} -o IdentitiesOnly=yes" "$out/" site-tseeley@apps:
    echo "published ${rev:0:7} to origin.tseeley.com"

# Serve the release before the current one again
rollback:
    ssh -i {{key}} -o IdentitiesOnly=yes site-tseeley@apps rollback
