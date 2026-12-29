# Image Variants
The `steamcmd` images come in two flavors, each designed for a specific use case.

## `steamcmd:latest`
This is the defacto image. If you are unsure about what your needs are, you probably want to use this one. It is designed to be used as the base to build other images off of. This image's default user is `steam`, any command executed in a higher layer `Dockerfile` will therefor be executed as that user.<br/>

## `steamcmd-slim:latest`
Use this image for `app_info_print` queries, workshop downloads, and server installs. It includes the 32-bit SteamCMD client and common shell tools such as `ls`, `grep`, and `tar`. It omits the 64-bit client files, so use `steamcmd:latest` to host game servers. CI verifies an anonymous query before publishing.

# Automatic Updates
Both images are rebuilt about every five days with the current SteamCMD client.

In `steamcmd`, SteamCMD checks for a newer client at startup. If Valve has released one since the image was built, each fresh container downloads it and restarts until you pull a rebuilt image.

In `steamcmd-slim`, startup updates are disabled by `steam.cfg`. The client version stays fixed until you pull a rebuilt image. If you remove `steam.cfg`, SteamCMD downloads the omitted files again.
