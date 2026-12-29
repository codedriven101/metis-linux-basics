# Linux 入門 1：檔案與目錄。
# 平台會讓容器保持運作，所以不需要 CMD。
FROM debian:stable-slim
# 中文檔案內容要能正常顯示
ENV LANG=C.UTF-8
RUN useradd -m -s /bin/bash student
COPY --chown=student:student files/home/ /home/student/
COPY files/site/ /srv/site/
# 檢查腳本比對用的原檔；學生改壞或刪錯時也能從這裡複製回來
RUN mkdir /opt/original \
 && cp /home/student/docs/server.txt /home/student/downloads/repot.txt /home/student/downloads/photo-list.txt /opt/original/ \
 && chmod 755 /opt/original && chmod 644 /opt/original/*
WORKDIR /home/student
