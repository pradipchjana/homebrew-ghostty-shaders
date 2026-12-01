# homebrew-ghostty-shaders

Homebrew tap for [ghostty-shaders](https://github.com/pradipchjana/ghostty-shaders), a keyboard-driven shader picker and live preview for Ghostty on macOS.

## Install

Install Ghostty first, then run:

```sh
brew install pradipchjana/ghostty-shaders/ghostty-shaders
```

Run the picker from inside Ghostty:

```sh
ghostty-shaders
```

The formula installs the picker and its bundled shaders. It does not install Ghostty itself.

## Update

```sh
brew update
brew upgrade ghostty-shaders
```

## Development

```sh
brew install --build-from-source ./Formula/ghostty-shaders.rb
brew test ghostty-shaders
brew audit --strict --new ghostty-shaders
```
