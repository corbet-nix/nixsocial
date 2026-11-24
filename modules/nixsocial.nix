# SPDX-License-Identifier: MIT OR Apache-2.0
# nixsocial — the public mechanism for social publishing clients and services.
#
# This module deliberately installs nothing yet. It exists so the option surface and the
# consumer wiring can be reviewed before the implementation (`c*`) is chosen. Values —
# identities, accounts, endpoints, secret references — belong in corbet-infra's social.nix,
# never here.

{ lib, config, ... }:
{
  options.nixsocial = {
    enable = lib.mkEnableOption "nixsocial social publishing";
  };

  config = lib.mkIf config.nixsocial.enable {
    # Populated when the implementation lands:
    # - the package(s) to install,
    # - the service/unit shape, if it is a daemon rather than a CLI,
    # - provider/backend selection.
  };
}
