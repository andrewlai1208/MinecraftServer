#!/bin/bash

# 確保 playit-cli 存在且有執行權限
if [ ! -f "./playit-cli" ]; then
    echo "找不到 playit-cli，請確認它放在這個資料夾。"
    exit 1
fi

echo "正在背景啟動 Playit.gg..."
./playit-cli > playit.log 2>&1 &
PLAYIT_PID=$!

# 設定當腳本結束時，自動關閉背景的 Playit
trap "echo '正在關閉 Playit.gg...'; kill $PLAYIT_PID 2>/dev/null; exit" INT TERM EXIT

# 稍微等一下讓 Playit 開始連線
sleep 2

echo "正在啟動 Minecraft 伺服器..."
cd server
java -Xms2G -Xmx6G -jar server.jar nogui

echo "伺服器已安全關閉！"
