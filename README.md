# Atkinson Next OCI image

This repo produces a container image that contains the Atkinson Hyperlegible Next font

It is intended to be `COPY`ed into a derived bootc container image, like so:

```dockerfile
FROM ghcr.io/perchnet/atkinson-next-oci:latest AS font
FROM ghcr.io/zirconium-dev/zirconium:latest

COPY --from=font / /
```

Or you can use bluebuild:

```yaml
name: image
base-image: ghcr.io/zirconium-dev/zirconium
image-version: latest
modules:
  - type: copy
    from: ghcr.io/perchnet/atkinson-next-oci:latest
    src: /
    dest: /
```