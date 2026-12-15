/*
 * SPDX-License-Identifier: GPL-3.0
 * SPDX-FileCopyrightText: 2025 elementary, Inc. (https://elementary.io)
 */

[DBus (name = "io.elementary.gala")]
public interface Dock.GalaDBus : Object {
    public abstract async void perform_action (int action) throws DBusError, IOError;

    private static GalaDBus? proxy;
    public static async void init () {
        try {
            proxy = yield Bus.get_proxy (SESSION, "io.elementary.gala", "/io/elementary/gala");
        } catch (Error e) {
            warning ("Failed to get Gala DBus proxy: %s", e.message);
        }
    }

    public static void open_multitasking_view () requires (proxy != null) {
        proxy.perform_action.begin (1);
    }
}
