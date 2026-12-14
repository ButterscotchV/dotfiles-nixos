{
  pkgs,
  libErosanix,
  ...
}:

let
  xwintab = pkgs.callPackage ./xwintab { };
in
{
  aternos-thanos = pkgs.callPackage ./aternos-thanos { };

  rebelle7-wine = pkgs.callPackage ./rebelle-wine {
    inherit xwintab libErosanix;
    wine = pkgs.wineWow64Packages.staging;
    sourceVersion = {
      major = "7";
      minor = "2";
      patch = "8";
      suffix = "";
    };
    hash = "sha256-hfuhaHZhITNWpurAhVOREE/EXZAzSLLHLK6P61BCT6c=";
  };

  rebelle8-wine = pkgs.callPackage ./rebelle-wine {
    inherit xwintab libErosanix;
    wine = pkgs.wineWow64Packages.staging;
    sourceVersion = {
      major = "8";
      minor = "5";
      patch = "0";
      suffix = "";
    };
    hash = "sha256-9MWDaPQf+s9pdhkW0SNkOU/MXRgp6dPBjfb04cLXixU=";
  };

  rebelle8 = pkgs.callPackage ./rebelle {
    sourceVersion = {
      major = "8";
      minor = "5";
      patch = "0";
      suffix = "";
    };
    hash = "sha256-N/kFulqh1ccOI6BsKHNHPWZxOPCbSEppyB/B7qMwELg=";
  };

  rebelle-thumbnailer = pkgs.callPackage ./rebelle-thumbnailer { };

  pinga = pkgs.callPackage ./pinga {
    inherit libErosanix;
    wine = pkgs.wineWow64Packages.stable;
  };

  pingo = pkgs.callPackage ./pingo {
    wine = pkgs.wineWow64Packages.stable;
  };

  insync-dolphin = pkgs.callPackage ./insync-dolphin {
    ECM = pkgs.kdePackages.extra-cmake-modules;
  };
}
