frpc systemd service
=====================

This repository contains simple scripts and a systemd unit to run frpc as a Ubuntu (systemd) service.

Files added
- `frpc.service` - systemd unit file intended to live in `/etc/systemd/system/frpc.service`.
- `install_service.sh` - installer that copies files to `/opt/frpc`, installs the unit, enables and starts the service. Run with `sudo`.
- `uninstall_service.sh` - stops/disables service and removes files from `/opt/frpc`.

Quick install

Run as root from the project directory:

```bash
sudo bash install_service.sh
```

Quick uninstall

```bash
sudo bash uninstall_service.sh
```

Customizing

- To run the service as a non-root user, edit `/etc/systemd/system/frpc.service` and add `User=youruser` under the `[Service]` section and ensure `/opt/frpc` is readable/executable by that user.
- If you want to place the files elsewhere, update `WorkingDirectory`, `ExecStart`, and `ExecStop` in the unit file or modify the installer scripts.

Notes

- The `start.sh` script was updated to exec the frpc binary using the script directory so relative paths work.
- The `stop.sh` script prefers `pkill` and falls back to `killall`.
