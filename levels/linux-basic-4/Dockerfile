# Linux 入門 4：管線與重新導向。
# 平台會讓容器保持運作，所以不需要 CMD。
FROM debian:stable-slim
# 中文檔案內容要能正常顯示
ENV LANG=C.UTF-8
RUN apt-get update && apt-get install -y --no-install-recommends less && rm -rf /var/lib/apt/lists/*
RUN useradd -m -s /bin/bash user
COPY --chown=user:user files/home/ /home/user/
COPY files/photos/ /srv/photos/
# 檢查腳本比對用的原檔；使用者改壞時也能從這裡複製回來
RUN mkdir /opt/original && cp /home/user/diary.txt /opt/original/
# 錯誤訊息題：大多數目錄一般使用者進不去，搜尋時會出現很多 Permission denied
RUN set -e; for i in $(seq 101 360); do d=/srv/archive/box-$i; mkdir -p $d; echo empty > $d/list.txt; \
      [ $((i % 4)) = 1 ] || chmod 700 $d; done; \
    echo 'ticket' > /srv/archive/box-137/ticket.txt
WORKDIR /home/user
