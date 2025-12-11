#!/bin/sh

# requires makeself https://github.com/megastep/makeself

CURRENT_DIR=$(pwd)
TMP_WORK_DIR=windsurf_plugin_installer
/bin/mkdir "$TMP_WORK_DIR"
cd $TMP_WORK_DIR
pwd

# Releases listed at https://github.com/Exafunction/codeium/releases?q=jetbrains-language-server-stable-v2.&expanded=true
# Use gh command line tool to search since the regular web page is overwhelmed
# gh release list --repo Exafunction/codeium --json name,publishedAt,tagName,isPrerelease \
#       --jq '[ .[] | select( .name | contains("jetbrains") and contains("stable") and contains("v2"))] | sort_by("publishedAt")' \
#       --limit 200
language_server_url="https://github.com/Exafunction/codeium/releases/download/jetbrains-language-server-stable-v2.6.1-55745f1600d079f4c1701873fa832e4f6168353b/language_server_macos_arm"
language_server_short_version="v2.6.1"
echo "Downloading language_server_macos_arm-${language_server_short_version}..."
/usr/bin/curl --output "language_server_macos_arm-${language_server_short_version}" \
              --no-progress-meter \
              --location \
              "${language_server_url}"
echo "Finished downloading language_server_macos_arm"

# Releases listed at https://plugins.jetbrains.com/plugin/20540-windsurf-plugin-for-python-js-java-go--/versions
# Must use --location to follow redirects
plugin_url="https://plugins.jetbrains.com/plugin/download?rel=true&updateId=906206"
plugin_short_version="v2.10.3"
echo "Downloading Windsurf plugin ${plugin_short_version}"
/usr/bin/curl --output "codeium-${plugin_short_version}.zip" \
              --no-progress-meter \
              --location \
              "${plugin_url}"
echo "Finished downloading Windsurf plugin"

# unzip plugin
# move language server binary into place and chmod

cd "${CURRENT_DIR}"
/bin/cp setup.sh "${TMP_WORK_DIR}"

/opt/homebrew/bin/makeself \
    --base64 --notemp \
    "${TMP_WORK_DIR}" \
    "windsurf-plugin-macos-${plugin_short_version}.sh" \
    "C1 Windsurf plugin self-extracting installer" \
    ./setup.sh
