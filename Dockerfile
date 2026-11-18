# METIS Linux 基礎範例關卡：家目錄裡的隱藏檔。
# 平台會讓容器保持運作（keep_alive），所以這裡不需要 CMD。
FROM debian:stable-slim

RUN useradd -m -s /bin/bash student

# 普通檔案：學生用 ls 看得到它們，卻看不到 .env
COPY --chown=student:student --chmod=0644 home/notes.txt home/todo.txt /home/student/
# 隱藏檔：只有 student 自己讀得到
COPY --chown=student:student --chmod=0600 home/.env /home/student/.env
