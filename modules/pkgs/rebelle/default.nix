{
  lib,
  appimageTools,
  fetchurl,
  sourceVersion,
  hash,
}:

appimageTools.wrapType2 (finalAttrs: rec {
  pname = "rebelle";
  version = with sourceVersion; "${major}.${minor}.${patch}${suffix}";

  src = fetchurl {
    url = "https://escapemotions1.b-cdn.net/products/rebelle/update/downloads/Rebelle_v${version}_Linux.AppImage";
    inherit hash;
  };

  extraInstallCommands = with sourceVersion; ''
    REBELLE_DESKTOP=$out/share/applications/com.escapemotions.rebelle${major}.desktop
    mv $out/bin/${pname} $out/bin/${pname}${major}
    install -m 444 -D ${finalAttrs.contents}/usr/share/applications/com.escapemotions.rebelle.desktop $REBELLE_DESKTOP
    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/256x256/apps/com.escapemotions.rebelle.png \
      $out/share/icons/hicolor/256x256/apps/com.escapemotions.rebelle.png
    substituteInPlace $REBELLE_DESKTOP \
      --replace-fail 'Exec=com.escapemotions.rebelle' 'Exec=${pname}${major}'
    echo "GenericName=Digital Painting" >> $REBELLE_DESKTOP
  '';

  meta = with lib; {
    description = "Real media paint software for digital painting, with simulation of real-world color mixing, blending, wet-diffusion and drying.";
    homepage = "https://www.escapemotions.com/products/rebelle";
    license = licenses.unfree;
    maintainers = with maintainers; [ ];
    platforms = [ "x86_64-linux" ];
  };
})
