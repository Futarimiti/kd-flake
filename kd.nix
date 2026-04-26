{
  lib,
  buildGoModule,

  pname ? "kd",
  version,
  src,
}:

buildGoModule {
  inherit pname version src;

  vendorHash = "sha256-bFKc5VCE3u9xQ8OhOkoIDU4imfXPdrorJw20KgE6xN0=";

  ldflags = [ "-s" ];

  # ERROR: Failed to create /homeless-shelter/Library/Caches/kdcache
  doCheck = false;

  meta = {
    description = "跨平台命令行词典 a command-line dictionary supported Linux/Win/Mac";
    homepage = "https://github.com/Karmenzind/kd";
    license = lib.licenses.mit;
    maintainers = [ ];
    mainProgram = "kd";
  };
}
