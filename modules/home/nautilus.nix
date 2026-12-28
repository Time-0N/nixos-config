{ config, pkgs, ... }:
let
  kitty = "${config.programs.kitty.package}/bin/kitty";
in
{
  home.packages = with pkgs; [
    nautilus
  ];

  xdg.dataFile."nautilus-python/extensions/open_in_kitty.py".text = ''
    from gi.repository import Gio, GObject, Nautilus


    class OpenInKitty(GObject.GObject, Nautilus.MenuProvider):
        def _items(self, name, location):
            # Network mounts (smb, sftp, ...) resolve to their local GVfs path.
            path = location.get_path() if location else None
            if path is None:
                return []

            item = Nautilus.MenuItem(name=name, label="Open in Kitty")
            item.connect("activate", self._open, path)
            return [item]

        def _open(self, _item, path):
            Gio.Subprocess.new(
                ["${kitty}", "--directory", path],
                Gio.SubprocessFlags.NONE,
            )

        def get_file_items(self, files):
            if len(files) != 1:
                return []

            file = files[0]
            location = file.get_location()
            if not file.is_directory():
                location = location.get_parent()
            return self._items("OpenInKitty::selection", location)

        def get_background_items(self, folder):
            return self._items("OpenInKitty::background", folder.get_location())
  '';
}
