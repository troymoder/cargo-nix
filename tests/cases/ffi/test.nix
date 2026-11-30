# A library with several crate types installs the ones for other languages.
{
  pkgs,
  workspace,
  ...
}: {
  checks.installed = pkgs.runCommand "installed" {} ''
    lib=${workspace.build {package = "ffi";}}/lib
    test -e $lib/libffi.so
    test -e $lib/libffi.a
    test ! -e $lib/libffi.rlib
    touch $out
  '';
}
