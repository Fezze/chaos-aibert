# Placeholder Dockerfile for future implementation.
# The repository currently contains documentation and design only.

FROM alpine:3.20

RUN adduser -D chaos
USER chaos
WORKDIR /repo

ENTRYPOINT ["sh", "-c"]
CMD ["echo 'Chaos AIbert implementation is not available yet. This repository currently contains documentation only.'"]
