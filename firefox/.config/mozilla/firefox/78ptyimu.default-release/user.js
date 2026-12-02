// Firefox re-applies this file at every startup, overriding about:config.
// Only put prefs here that should never change; set the rest in about:config.

// Load chrome/userChrome.css
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Round the bottom window corners too, like GNOME/libadwaita apps (top ones already are)
user_pref("widget.gtk.rounded-bottom-corners.enabled", true);

// Prevent DNS/WebRTC leaks around OpenWrt Fake-IP and container SOCKS5 proxy
user_pref("network.trr.mode", 5);
user_pref("network.proxy.socks_remote_dns", true);
user_pref("media.peerconnection.enabled", false);
user_pref("media.peerconnection.ice.proxy_only_if_behind_proxy", true);
