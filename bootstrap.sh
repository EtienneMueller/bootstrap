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
curl -fsSL https://raw.githubusercontent.com/EtienneMueller/bootstrap/main/Brewfile.bootstrap -o /tmp/Brewfile.bootstrap
brew bundle --file=/tmp/Brewfile.bootstrap
rm -f /tmp/Brewfile.bootstrap

open -a "Firefox" "https://www.pcloud.com/how-to-install-pcloud-drive-mac-os.html?download=mac"

echo "==> Bootstrap complete!"
