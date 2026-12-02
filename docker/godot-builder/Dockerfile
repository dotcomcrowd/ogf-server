FROM ubuntu:24.04
ARG GODOT_VERSION=4.7.2
RUN apt-get update && apt-get install -y --no-install-recommends wget unzip ca-certificates fontconfig && rm -rf /var/lib/apt/lists/*
RUN wget -q https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}-stable/Godot_v${GODOT_VERSION}-stable_linux.x86_64.zip && unzip -q Godot_v${GODOT_VERSION}-stable_linux.x86_64.zip && mv Godot_v${GODOT_VERSION}-stable_linux.x86_64 /usr/local/bin/godot && rm *.zip
RUN wget -q https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}-stable/Godot_v${GODOT_VERSION}-stable_export_templates.tpz && mkdir -p /root/.local/share/godot/export_templates/${GODOT_VERSION}.stable && unzip -q Godot_v${GODOT_VERSION}-stable_export_templates.tpz && mv templates/* /root/.local/share/godot/export_templates/${GODOT_VERSION}.stable/ && rm -rf templates *.tpz
WORKDIR /work
ENTRYPOINT ["godot", "--headless"]
