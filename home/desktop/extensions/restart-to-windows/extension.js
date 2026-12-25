// Adds "Restart to Windows" to the power menu (below Restart).
// Reboots once into systemd-boot's auto-detected Windows entry, the same as
// `systemctl reboot --boot-loader-entry=auto-windows`.

import Clutter from "gi://Clutter";
import Gio from "gi://Gio";
import GLib from "gi://GLib";

import { Extension } from "resource:///org/gnome/shell/extensions/extension.js";
import * as Dialog from "resource:///org/gnome/shell/ui/dialog.js";
import * as Main from "resource:///org/gnome/shell/ui/main.js";
import * as ModalDialog from "resource:///org/gnome/shell/ui/modalDialog.js";
import { PopupMenuItem } from "resource:///org/gnome/shell/ui/popupMenu.js";

const ENTRY = "auto-windows";
const MENU_POSITION = 2; // Suspend, Restart…, *here*, Power Off…

export default class RestartToWindowsExtension extends Extension {
  enable() {
    if (!this._hasWindowsEntry()) {
      console.warn(
        `restart-to-windows: no "${ENTRY}" boot entry, not adding menu item`,
      );
      return;
    }

    this._whenQuickSettingsReady(() => {
      const menu =
        Main.panel.statusArea.quickSettings._system.quickSettingsItems[0].menu;
      this._item = new PopupMenuItem("Restart to Windows…");
      this._item.connect("activate", () => this._confirm());
      menu.addMenuItem(this._item, MENU_POSITION);
    });
  }

  disable() {
    if (this._sourceId) {
      GLib.Source.remove(this._sourceId);
      this._sourceId = null;
    }
    this._item?.destroy();
    this._item = null;
  }

  _hasWindowsEntry() {
    try {
      const logind = Gio.DBusProxy.new_for_bus_sync(
        Gio.BusType.SYSTEM,
        Gio.DBusProxyFlags.NONE,
        null,
        "org.freedesktop.login1",
        "/org/freedesktop/login1",
        "org.freedesktop.login1.Manager",
        null,
      );
      const entries =
        logind.get_cached_property("BootLoaderEntries")?.deepUnpack() ?? [];
      return entries.includes(ENTRY);
    } catch (e) {
      console.error(e);
      return false;
    }
  }

  // The system menu is created asynchronously at startup
  _whenQuickSettingsReady(action) {
    if (Main.panel.statusArea.quickSettings._system) {
      action();
      return;
    }
    this._sourceId = GLib.idle_add(GLib.PRIORITY_DEFAULT, () => {
      if (!Main.panel.statusArea.quickSettings._system)
        return GLib.SOURCE_CONTINUE;
      this._sourceId = null;
      action();
      return GLib.SOURCE_REMOVE;
    });
  }

  _confirm() {
    const dialog = new ModalDialog.ModalDialog({ styleClass: "modal-dialog" });
    dialog.contentLayout.add_child(
      new Dialog.MessageDialogContent({
        title: "Restart to Windows?",
        description: "Unsaved work in open apps will be lost.",
      }),
    );
    dialog.setButtons([
      {
        label: "Cancel",
        action: () => dialog.close(),
        key: Clutter.KEY_Escape,
      },
      {
        label: "Restart",
        action: () => {
          dialog.close();
          GLib.spawn_command_line_async(
            `systemctl reboot --boot-loader-entry=${ENTRY}`,
          );
        },
        default: true,
      },
    ]);
    dialog.open();
  }
}
