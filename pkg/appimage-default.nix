{
  appimageTools,
  src,
  pname,
  version,
  extraPkgs,
}:

appimageTools.wrapType2 {
  inherit
    src
    pname
    version
    extraPkgs
    ;
}
