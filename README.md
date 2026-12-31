# metis-linux-basics

[METIS](https://github.com/codedriven101/metis) 的 Linux 基礎範例關卡映像：學生以 `student` 登入一台 Linux 主機，找出家目錄裡的隱藏檔 `.env`，讀出裡面的 flag。

這個 repo 也是「Linux 主機」關卡的範本：照著改 `Dockerfile` 與 `home/` 裡的檔案，就能做出自己的題目。

## Linux 入門系列

`levels/` 是一系列關卡的映像，每關一個目錄。推 tag `<目錄名稱>-v<版本>` 就會建置那一關，例如 `linux-basic-1-v1.0.0` 會產生 `ghcr.io/codedriven101/linux-basic-1:v1.0.0`。

| 關卡 | 內容 |
| :-- | :-- |
| `linux-basic-1` | 檔案與目錄：`pwd`、`ls`、`cd`、`cat`、`mkdir`、`cp`、`mv`、`rm` |
| `linux-basic-2` | 檔案閱讀與搜尋：`head`、`tail`、`less`、`find` |
| `linux-basic-3` | 文字搜尋：`grep` |
| `linux-basic-4` | 管線與重新導向：`>`、`>>`、`2>`、`\|`、`wc`、`sort`、`uniq` |
| `linux-basic-5` | 權限：`ls -l`、`id`、`chmod` |

## 映像

```
ghcr.io/codedriven101/metis-linux-basics:v1.0.0
```

推 `v*` tag 時由 GitHub Actions（`.github/workflows/build-image.yml`）建置並推到 ghcr，job summary 會印出含 `@sha256:` 的完整名稱。

## 在關卡編輯器怎麼填

| 欄位 | 填什麼 |
| :-- | :-- |
| 目標 → 類型 | Linux 主機 |
| 映像 | `ghcr.io/codedriven101/metis-linux-basics:v1.0.0` |
| 登入使用者 | `student`（預設） |
| shell | `/bin/bash`（預設） |
| 難度／預估時間 | easy／10m |

題目只有一題：

- **題目標題**：找出隱藏的設定檔
- **題目說明**：

  > 前一位工程師把網站設定放在家目錄的設定檔裡，可是用 `ls` 什麼都看不到。打開平板的「目標主機」終端機，找出設定檔裡的 `FLAG`。

- **答案**：`FLAG{dotenv_is_hidden}`（不要勾「忽略大小寫」）
- **提示**：
  1. 名稱以 `.` 開頭的檔案是隱藏檔，`ls` 預設不會列出來。試試 `ls -a`。（扣分 0.1）
  2. 用 `cat ~/.env` 讀出檔案內容，找 `FLAG=` 那一行。（扣分 0.3）

## 映像裡有什麼

| 路徑 | 擁有者／權限 | 用途 |
| :-- | :-- | :-- |
| `/home/student/notes.txt`、`todo.txt` | student / 644 | 用 `ls` 看得到的普通檔案，給學生線索 |
| `/home/student/.env` | student / 600 | 隱藏檔，flag 在這裡 |

- 沒有 `CMD`：METIS 的 Linux 主機目標會讓容器保持運作（`keep_alive`），映像自己的 CMD／ENTRYPOINT 不會執行。
- 映像必須有 `/bin/sh`、`sleep`、登入使用者與 shell；`debian`、`ubuntu`、`alpine` 為基底都沒問題。

## 改成自己的題目

1. 改 `home/` 裡的檔案與 `Dockerfile` 的 `COPY`（用 `--chown`、`--chmod` 設定擁有者與權限）。
2. 本機確認：

   ```sh
   docker build -t linux-basics:dev .
   docker run --rm -it -u student -w /home/student linux-basics:dev bash
   ```

3. 推一個新 tag（例如 `v1.1.0`），把編輯器的映像改成新 tag，重新自動檢查與試玩。
