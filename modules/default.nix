{ lib, ... }: {
    imports = lib.filter
        (f: f != ./default.nix && lib.hasSuffix ".nix" (toString f))
        (lib.filesystem.listFilesRecursive ./.);
}
