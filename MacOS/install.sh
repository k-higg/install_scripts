#!/bin/bash

declare -a FOMULAE_PKGS=(
    "bash"
    "cmake"
    "gcc"
    "git"
    "glfw"
    "go"
    "molten-vk"
    "neovim"
    "ninja"
    "nmap"
    "pkg-config"
    "python"
    "vulkan-headers"
    "vulkan-tools"
    "vulkan-validationlayers"
    "wget"
)

declare -a CASKS_PKGS=(
    "bartender"
    "clion"
    "discord"
    "docker-desktop"
    "ghostty"
    "gimp"
    "godot"
    "keepassxc"
    "parallels"
    "reaper"
    "tiled"
    "twingate"
    "zen"
)

DOT_FILES=""

echo -e "Checking if Command line tools have been installed.."
if xcode-select -p 2>&1; then
    echo -e "Command line tools are already installed.\n"
else
    echo -e "Installing Command line tools..\n"
    xcode-select --install
fi

echo "Checking if HomeBrew is installed.."
if brew -v 2>&1; then
    echo -e "HomeBrew is already installed.\n"
else
    echo -e "Installing HomeBrew..\n"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

USER=$(whoami)
echo "Adding Homebrew to PATH.."
echo >>/Users/${USER}/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >>/Users/${USER}/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

echo "Installing Nerd Fonts.."
brew install --cask font-zed-mono-nerd-font
brew install --cask font-jetbrains-mono-nerd-font
brew install --cask font-symbols-only-nerd-font

echo "Attempting to install formulae packages: ${FOMULAE_PKGS[@]}.."
brew install ${FOMULAE_PKGS[@]}

echo "Attempting to install casks: ${CASKS_PKGS[@]}.."
brew install ${CASKS_PKGS[@]}

echo "Adding exports to PATH.."
echo "export VK_ICD_FILENAMES=/opt/homebrew/opt/vulkan-tools/lib/mock_icd/VkICD_mock_icd.json" >>/Users/${USER}/.zprofile
echo "export VK_LAYER_PATH=/opt/homebrew/opt/vulkan-validationlayers/share/vulkan/explicit_layer.d" >>/Users/${USER}/.zprofile
echo "export VK_ICD_FILENAMES=/opt/homebrew/opt/vulkan-tools/lib/mock_icd/VkICD_mock_icd.json" >>/Users/${USER}/.zprofile
echo "export VK_LAYER_PATH=/opt/homebrew/opt/vulkan-validationlayers/share/vulkan/explicit_layer.d" >>/Users/${USER}/.zprofile

echo "Verifying that Vulkan was exported properly.."
vulkaninfo --summary

# get dot files and move them to the correct directories
