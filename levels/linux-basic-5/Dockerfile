# Linux 入門 5：權限。
# 平台會讓容器保持運作，所以不需要 CMD。
FROM debian:stable-slim
# 中文檔案內容要能正常顯示
ENV LANG=C.UTF-8
RUN useradd -m -s /bin/bash user \
 && groupadd design && groupadd sales && groupadd finance && usermod -aG design user
COPY --chown=user:user files/home/ /home/user/
COPY files/office/ /srv/office/
COPY files/team/ /srv/team/
# git 只記錄能不能執行，其他權限都在這裡設定
RUN cd /srv/office && chmod 644 agenda.txt phone.txt rules.txt && chmod 664 budget.txt && chmod 666 notice.txt && chmod 640 plan.txt \
 && cd /srv/team && chgrp sales north.txt && chgrp design south.txt && chgrp finance west.txt && chmod 640 *.txt \
 && cd /home/user && chmod 644 report.sh budget.txt box/note.txt && chmod 600 box
WORKDIR /home/user
