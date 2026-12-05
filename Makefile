.PHONY: install pkgs-install root-install uninstall

TARGET  := $(HOME)
MODULES := dwm git mutt picom tmux vim xorg zsh scripts user-dirs mime clang-utils mpv
# Not stowed (optional): bash nginx

install:
	stow -v -R -t $(TARGET) $(MODULES)

pkgs-install:
	sudo xbps-install -S $$(cat pkgs.txt)

root-install:
	sudo install -D -m 644 -o root -g root xorg-system/etc/X11/xorg.conf.d/00-keyboard.conf /etc/X11/xorg.conf.d/00-keyboard.conf
	sudo install -D -m 600 -o root -g root nftables/etc/nftables.conf /etc/nftables.conf
	sudo install -D -m 755 -o root -g root acpid/etc/acpi/handler.sh /etc/acpi/handler.sh
	sudo install -D -m 755 -o root -g root void-maint/usr/local/bin/void-maintenance /usr/local/bin/void-maintenance
	sudo install -D -m 644 -o root -g root void-maint/etc/logrotate.d/void-maintenance /etc/logrotate.d/void-maintenance

uninstall:
	stow -v -D -t $(TARGET) $(MODULES)
