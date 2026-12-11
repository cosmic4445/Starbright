var bar = new Panel;
bar.location = "top";
bar.height = 34;
bar.floating = true;

var menu = bar.addWidget("org.kde.plasma.kickoff");
menu.currentConfigGroup = ["General"];
menu.writeConfig("icon", "starbright-logo");

bar.addWidget("org.kde.plasma.panelspacer");
var clock = bar.addWidget("org.kde.plasma.digitalclock");
clock.currentConfigGroup = ["Appearance"];
clock.writeConfig("showDate", true);
clock.writeConfig("dateDisplayFormat", "BesideTime");
bar.addWidget("org.kde.plasma.panelspacer");
bar.addWidget("org.kde.plasma.systemtray");

var dock = new Panel;
dock.location = "bottom";
dock.height = 64;
dock.lengthMode = "fit";
dock.alignment = "center";
dock.floating = true;
dock.hiding = "dodgewindows";

var pinned = [
    "org.kde.dolphin.desktop",
    "firefox-esr.desktop",
    "org.kde.konsole.desktop",
    "org.kde.discover.desktop",
    "systemsettings.desktop",
    "install-debian.desktop"
];
var launchers = [];
for (var i = 0; i < pinned.length; i++) {
    if (applicationExists(pinned[i]))
        launchers.push("applications:" + pinned[i]);
}

var tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", launchers);
tasks.writeConfig("iconSpacing", 2);

var all = desktops();
for (var d = 0; d < all.length; d++) {
    var desk = all[d];
    desk.wallpaperPlugin = "org.kde.image";
    desk.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    desk.writeConfig("Image", "file:///usr/share/wallpapers/Starbright/");
    desk.currentConfigGroup = [];
    if (d === 0)
        desk.addWidget("org.kde.plasma.digitalclock", 48, 64, 420, 180);
}
