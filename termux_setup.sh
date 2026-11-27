#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "STROMX Android source workspace setup"
pkg update -y
pkg install -y git unzip nano curl

mkdir -p "$HOME/STROMX"
cd "$HOME/STROMX"

if [ ! -d "STROMXGameStudio" ]; then
  echo "Extract the downloaded STROMX UE5 ZIP into $HOME/STROMX first."
  echo "Expected folder: $HOME/STROMX/STROMXGameStudio"
  exit 1
fi

cd STROMXGameStudio
if [ ! -d .git ]; then
  git init
fi

git config user.name "STROMX Developer"
echo
echo "Workspace ready: $PWD"
echo "Git repository initialized. No local web server has been started."
echo "Next: connect a remote GitHub repository using its HTTPS URL."
