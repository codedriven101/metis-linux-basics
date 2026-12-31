# Linux 入門 3：文字搜尋。
# 平台會讓容器保持運作，所以不需要 CMD。
FROM debian:stable-slim
# 中文檔案內容要能正常顯示
ENV LANG=C.UTF-8
RUN apt-get update && apt-get install -y --no-install-recommends less && rm -rf /var/lib/apt/lists/*
RUN useradd -m -s /bin/bash user
COPY --chown=user:user files/home/ /home/user/
COPY files/app/ /srv/app/
WORKDIR /home/user
