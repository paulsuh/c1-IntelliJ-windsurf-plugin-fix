#!/bin/zsh

# Use zsh instead of sh for read -q

# Installs the Windsurf plugin for PyCharm after it has been
# self-extracted from the installer script.

# check if PyCharm is running
if pgrep -f pycharm > /dev/null; then
  echo "WARNING: PyCharm appears to be running."
  while true; do
    read -q 'yes_or_no?Quit PyCharm and install the plugin (y) or exit the installer (N)'
    case $yes_or_no in
      y ) osascript -e 'tell application "PyCharm" to quit' > /dev/null
          echo "Waiting 10 seconds for PyCharm to exit."
          sleep 15
          if pgrep -f pycharm > /dev/null; then
            echo "WARNING: PyCharm appears to be still running."
          else
            break
          fi
          ;;
      n ) exit 0;;
    esac
  done
fi

# figure out proper destination directory under ~/Library
# using current version of PyCharm
jetbrains_dir="${HOME}/Library/Application Support/JetBrains"
pycharm_app_support_dir=$(/bin/ls -dtr ${jetbrains_dir}/PyCharm* | /usr/bin/tail -1)
pycharm_plugin_dir="${pycharm_app_support_dir}/plugins"

# remove existing plugin
/bin/rm -rf "${pycharm_plugin_dir}/codeium"

# move new plugin with language server into place
/bin/mv codeium "${pycharm_plugin_dir}/codeium"
echo "Windsurf plugin with language server installed in ${pycharm_plugin_dir}"

# clean up installer folder
