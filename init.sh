#!/bin/bash
# Cache provider plugins
mkdir -p "$HOME/.terraform.d/plugin-cache"
cat << 'EOF' > "$HOME/.terraformrc"
plugin_cache_dir   = "$HOME/.terraform.d/plugin-cache"
disable_checkpoint = true
EOF

# Init
for stack in storage compute; do
    terraform -chdir=$stack init
done