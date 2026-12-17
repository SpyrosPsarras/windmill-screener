# Files only. epaflix pins this image by digest; an init container in its windmill-deploy CronJob copies
# /bundle into an emptyDir, and the deploy job pushes it to Windmill with the protected wmill.yaml from GitOps.
FROM docker.io/library/busybox:1.38.0@sha256:850f8d5ddea5167d5818f023fbbf809d9dcffc9d3c844e597e26b27b401ab7d5
LABEL org.opencontainers.image.source=https://github.com/SpyrosPsarras/windmill-screener
COPY f/ /bundle/f/
COPY wmill-lock.yaml /bundle/wmill-lock.yaml
ARG REVISION
RUN echo "$REVISION" | grep -Eqx '[0-9a-f]{40}' && echo "$REVISION" > /bundle/REVISION
ENTRYPOINT ["cp", "-R"]
