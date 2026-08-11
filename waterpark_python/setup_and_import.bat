@echo off
chcp 65001 > nul
cd /d %~dp0

echo [1/5] 仮想環境を作成中...
if exist venv (echo 仮想環境は既に存在します) else (
    python -m venv venv
)
call venv\Scripts\activate

echo [2/5] 必要なライブラリをインストール中...
.\venv\Scripts\python -m pip install --upgrade pip
.\venv\Scripts\pip install django pymysql

echo [3/5] DBマイグレーションを実行中...
.\venv\Scripts\python manage.py makemigrations shop
.\venv\Scripts\python manage.py migrate

echo [4/5] システムファイルの初期化...
.\venv\Scripts\python -m compileall shop config > nul 2>&1

echo [5/5] CSVデータのインポートを実行中...
.\venv\Scripts\python manage.py import_csv

echo ==================================================
echo  完了しました！
echo ==================================================
pause