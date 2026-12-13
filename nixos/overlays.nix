{ ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      makemkv = prev.makemkv.overrideAttrs (old: {
        srcs = [
          (final.fetchurl {
            url = "https://www.makemkv.com/download/makemkv-bin-${old.version}.tar.gz";
            hash = "sha256-T4udI7ymchGT+vZb6IrPoCUTp6aDy03q+HzxcXDFG3k="; # new bin hash
          })
          (final.fetchurl {
            url = "https://www.makemkv.com/download/makemkv-oss-${old.version}.tar.gz";
            hash = "sha256-NSEj5HAwskRYF5APRVOUCTXpc0kIMeW64Q3HJJA/MWE=";
          })
        ];
      });
    })
  ];
}
