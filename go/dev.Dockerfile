FROM golang:1.26

ARG USER_ID=1000
ARG GROUP_ID=1000

RUN groupadd -g ${GROUP_ID} appuser && \
    useradd -u ${USER_ID} -g ${GROUP_ID} -s /bin/bash -m appuser && \
    # battletested solution to avoid "useradd: user 'appuser' already exists" error when building the image multiple times
    # useradd -l -u ${USER_ID} -g  appuser appuser && \
    install -d -m 0755 -o appuser -g appuser /home/appuser/app

USER appuser

WORKDIR /home/appuser/app

#CMD ["go", "run", "main.go"]
CMD ["tail", "-f", "/dev/null"]