# Build the static export with the org's imported Node image.
FROM docker.io/library/node:22-alpine@sha256:ffa7e4953a77541cb9a9fc153ef4a55087b4d2c6af82fe8395b95beff5465f91 AS build
WORKDIR /build
RUN corepack enable
COPY package.json yarn.lock .yarnrc.yml ./
RUN yarn install --immutable
COPY . .
# Donation links, inlined at build time. Unset, their buttons are hidden.
ARG NEXT_PUBLIC_DONATION_WOF_URL=""
ARG NEXT_PUBLIC_DONATION_ECOSYSTEM_URL=""
ENV NEXT_PUBLIC_DONATION_WOF_URL=$NEXT_PUBLIC_DONATION_WOF_URL \
    NEXT_PUBLIC_DONATION_ECOSYSTEM_URL=$NEXT_PUBLIC_DONATION_ECOSYSTEM_URL
RUN yarn build

FROM scratch
COPY --from=build /build/out /assets
