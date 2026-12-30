# SPDX-License-Identifier: GPL-2.0-or-later
# Standalone Home Manager, evaluated for the current login user.
{ ... }:
{
  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";
  home.stateVersion = "25.05";

  # Add personal settings one at a time after checking existing files.
}
