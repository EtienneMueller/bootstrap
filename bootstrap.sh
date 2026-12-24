#!/bin/bash
set -e

echo "==> Setting up Touch ID for sudo..."
if [ -f /etc/pam.d/sudo_local.template ] && [ ! -f /etc/pam.d/sudo_local ]; then
  sudo cp /etc/pam.d/sudo_local.template /etc/pam.d/sudo_local
  sudo sed -i '' 's/#auth/auth/' /etc/pam.d/sudo_local
fi

echo "==> Checking Xcode Command Line Tools..."
if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
fi

echo "==> Installing Homebrew..."
if ! command -v brew >/dev/null 2>&1; then
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

echo "==> Installing bootstrap packages via Homebrew..."
curl -fsSL https://raw.githubusercontent.com/EtienneMueller/bootstrap/main/Brewfile | brew bundle --file=-

echo "==> GitHub Authentication..."
gh auth login -p ssh -w

echo "==> Logging in to Proton Pass..."
pass-cli test >/dev/null 2>&1 || pass-cli login

echo "==> Cloning dotfiles repository.."
DOTFILES_DIR="$HOME/Developer"
if [ ! -d "$DOTFILES_DIR" ]; then
  gh repo clone EtienneMueller/dotfiles "$DOTFILES_DIR"
fi

echo "==> Download pCloud Drive via Firefox..."
open -a "Firefox" "https://www.pcloud.com/how-to-install-pcloud-drive-mac-os.html?download=mac"
until ls ~/Downloads/pCloud* >/dev/null 2>&1 && ! ls ~/Downloads/*.crdownload >/dev/null 2>&1 && ! ls ~/Downloads/*.part >/dev/null 2>&1; do
  sleep 2
done

DMG_PATH=$(ls -t ~/Downloads/pCloud*.dmg | head -n 1)

echo "==> Installing pCloud Drive from $DMG_PATH..."
hdiutil attach "$DMG_PATH" -nobrowse -quiet
cp -R "/Volumes/pCloud Drive/pCloud Drive.app" /Applications/
hdiutil detach "/Volumes/pCloud Drive" -quiet

rm -f "$DMG_PATH"

echo "==> Bootstrap complete!"
