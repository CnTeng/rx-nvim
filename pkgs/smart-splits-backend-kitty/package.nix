{
  lib,
  vimUtils,
  fetchFromGitHub,
}:
vimUtils.buildVimPlugin {
  pname = "smart-splits-backend-kitty";
  version = "0-unstable-2026-12-18";

  src = fetchFromGitHub {
    owner = "smart-splits-nvim";
    repo = "backend-kitty";
    rev = "2190fa9e268dfce2bc194859b4d4890adf1e7ae3";
    hash = "sha256-ZfYXwQTLDFMm+O/c7jhFI/3FCWeKgsTkQmuqmj/y0JU=";
  };

  meta = {
    description = "Kitty backend for smart-splits.nvim";
    homepage = "https://github.com/smart-splits-nvim/backend-kitty";
    license = lib.licenses.mit;
  };
}
