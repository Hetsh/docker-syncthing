FROM hetsh/alpine:20261128-2
ARG LAST_UPGRADE="2026-12-20T13:30:37+01:00"
RUN apk upgrade --no-cache && \
	apk add --no-cache \
		syncthing=2.1.7-r0

ENTRYPOINT ["syncthing", "--gui-address=0.0.0.0:8384", "--no-browser", "--home=/data"]
