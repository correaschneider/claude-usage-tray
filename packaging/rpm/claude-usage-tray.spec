Name:           claude-usage-tray
Version:        %{version}
Release:        1%{?dist}
Summary:        Claude subscription usage in the system tray
License:        MIT
URL:            https://github.com/correaschneider/claude-usage-tray
Source0:        %{name}-%{version}.tar.gz
BuildArch:      noarch
Requires:       python3 python3-gobject gtk3 libayatana-appindicator-gtk3

%description
Shows the 5-hour, 7-day and per-model limits of a Claude subscription plus
today's token count as a tray indicator with four display styles.

%prep
%setup -q

%install
install -Dm755 src/%{name} %{buildroot}%{_bindir}/%{name}
install -Dm644 data/%{name}.desktop %{buildroot}%{_datadir}/applications/%{name}.desktop
install -Dm644 data/%{name}.desktop %{buildroot}%{_sysconfdir}/xdg/autostart/%{name}.desktop
install -Dm644 data/%{name}.svg %{buildroot}%{_datadir}/icons/hicolor/scalable/apps/%{name}.svg
install -Dm644 data/%{name}.png %{buildroot}%{_datadir}/icons/hicolor/256x256/apps/%{name}.png

%files
%license LICENSE
%doc README.md
%{_bindir}/%{name}
%{_datadir}/applications/%{name}.desktop
%{_sysconfdir}/xdg/autostart/%{name}.desktop
%{_datadir}/icons/hicolor/scalable/apps/%{name}.svg
%{_datadir}/icons/hicolor/256x256/apps/%{name}.png
