# Document for Healthplayer SDK with Android

# For Normal User
## 確認方法

### Initialize
```Bash
# first clone or copy all dir and files
# ` git clone kyoino@kyoino.git.backlog.jp:/HP_SDK/hp-docs.git ``
# or
cp hp-docs
# and see files in document build folder
# file:///( download folder )/document/build/html/index.html
```

## 内部向け
`https://preview-kyoino.backlog.jp/git/HP_SDK/hp-docs.git/master/document/build/html/index.html` でも確認出来ます.

# For development User
## Build Documents
京都イノベーションでの作成分では, [Sphinx](https://www.sphinx-doc.org/ja/master/) を利用しています.
Makefileが同梱されていますので、以下の通りPython及びsphinxをインストールすることで,
HTMLやtxt ファイル, Latex等様々な形式で作成することが出来ます.
Initializeの項目で clone したフォルダのpathを ${project_root} として(e.x. `/home/hogehoge/downloads/`)

```Bash
# Use python version 3.4 or later
cd ${project_root}/document
# Initialize python evironment
python -m venv .venv
.venv/bin/activate
# install packages for make documents by pip 
# このコマンドは基本初回のみ実行で構いません
pip install -r requirements.txt
# to show make target list
make
# for example, make html files
make html
```
