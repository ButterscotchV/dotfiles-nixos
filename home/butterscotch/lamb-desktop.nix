{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    # === VR ===
    wayvr

    # === VRChat ===
    alcom
    unityhub
    vrcx
  ];

  programs.git.signing = {
    key = "6787CAC34691043E";
    signByDefault = true;
  };
}
