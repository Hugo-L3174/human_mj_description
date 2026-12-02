{
  description = "human-mj-description: integration of mc-human in mc-mujoco";

  inputs = {
    mc-rtc-nix.url = "github:mc-rtc/nixpkgs";
  };

  outputs =
    inputs:
    inputs.mc-rtc-nix.lib.mkMcRtcModule inputs (
      { lib, ... }:
      {
        mc-rtc-superbuild =
          { pkgs, ... }:
          {
            enable = true;
            configurations = {
              human-mj-description = {
                extends = [ "minimal" ];
                mainRobot = "human";
                enabled = "Posture";
                runtime = {
                  apps = [
                    pkgs.mc-mujoco
                  ];
                };
                devel = {
                  robots = [ pkgs.mc-human ];
                };
              };
            };
          };

        flakoboros = {
          overrideAttrs.human-mj-description = {
            src = lib.cleanSource ./.;
          };
          overrides.mc-mujoco-robots =
            { pkgs-final, ... }:
            {
              robots = with pkgs-final; [
                human-mj-description
              ];
            };
          overrides.mc-mujoco =
            { pkgs-final, ... }:
            {
              inherit (pkgs-final) mc-mujoco-robots;
            };
        };
      }
    );
}
