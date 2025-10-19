# Nova Studio Docker

This is docker image of Nova Studio AI software (玲珑星核智玲软件包).

**Notice**: This is not official docker image and is only for Linglong Nova Studio PC.

## Modules

This image is built with module the following modules pre-initialized.
- `novalauncher`
- `sysll`
- `openwebui`
- `compfyui`
- `aippt`

## Build image

Run `./build/nova-studio.sh` to build. An imaged named as `kuwii/nova-studio` will be built.

## Run image

Unlike other images that just needs a simple `docker run` command, to use the hardware and keep data persisted, some extra parameters needs to be provided.

A default command is provided in `./bin/run-nova-studio`, which can be used as a reference.

