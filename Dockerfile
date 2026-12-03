FROM kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive
ENV USER=kali
ENV HOME=/home/kali
ENV DISPLAY=:1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates \
       dbus-x11 \
       firefox-esr \
       fonts-dejavu \
       novnc \
       websockify \
       tigervnc-standalone-server \
       xfce4 \
       xfce4-terminal \
       xterm \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --shell /bin/bash --groups video,audio kali \
    && install -d -o kali -g kali /home/kali/.vnc

COPY --chmod=755 scripts/desktop-entrypoint.sh /usr/local/bin/desktop-entrypoint
COPY --chmod=755 scripts/desktop-session.sh /usr/local/bin/desktop-session

USER kali
WORKDIR /home/kali

EXPOSE 6080

ENTRYPOINT ["/usr/local/bin/desktop-entrypoint"]
