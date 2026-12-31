# Linux 入門 2：檔案閱讀與搜尋。
# 平台會讓容器保持運作，所以不需要 CMD。
FROM debian:stable-slim
# 中文檔案內容要能正常顯示
ENV LANG=C.UTF-8
RUN apt-get update && apt-get install -y --no-install-recommends less && rm -rf /var/lib/apt/lists/*
RUN useradd -m -s /bin/bash user
COPY --chown=user:user files/home/ /home/user/
COPY files/share/ /srv/share/
# 依大小搜尋用的檔案：只有一個超過 10M
RUN truncate -s 14M /srv/share/support/2024/q4/camera-0417.raw \
 && truncate -s 6M /srv/share/design/2025/q2/poster-0533.raw \
 && truncate -s 3M /srv/share/sales/2026/q1/camera-0902.raw
WORKDIR /home/user
