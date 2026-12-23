# Container image that runs your code
FROM denoland/deno:latest@sha256:1a0ab94dea00a082299e85063c19ffb821ab797f3c5f7539212a866bb1ebe34c

# Copies your code file from your action repository to the filesystem path `/` of the container
COPY mod.ts /mod.ts
COPY entrypoint.sh /entrypoint.sh

# Code file to execute when the docker container starts up (`entrypoint.sh`)
ENTRYPOINT ["/entrypoint.sh"]
