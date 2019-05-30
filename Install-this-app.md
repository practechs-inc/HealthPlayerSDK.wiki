# このサンプルアプリの導入及び使用方法(v1.0時点)
## 環境の用意
- Android studioをインストールしてください
  必要に応じてエミュレータや実機を用意します。
### 推奨環境
#### editor
  - Android studio
#### OS
  - Mac OS
  - Ubuntu 16.04 LTS 64bit
### 動作確認端末
  - Android version 8.0.0 SO-01J 等
## コードの用意
- git を用いた方法(推奨)
  `git@github.com:practechs-inc/HealthPlayerSDK.git` (このgithubのrepo）から取得出来ます。
  動作確認済みな物はmaster及び`v1.0` のタグがついたコミットですので, どちらかでチェックアウトをして使用して下さい。
- zipファイルから取得する方法
  githubの[このrepositoryのトップページ]() から 右側の `Clone or download` をクリックし、zipファイルを取得します。 
  masterブランチでは無く、特定のブランチでの動作を確認したい場合は左側にある`Branch` ボタンをクリックしてブランチやタグを選びます
  上記、gitを用いた方法同様、適切なブランチやタグのついたものを選択して下さい。
  こちらを任意のフォルダに展開します。

## アプリのコードのインポート
  Android studioで、上記でダウンロードしたものを開きます。
  既存のプロジェクトのページからの場合は、メニューバーの`ファイル` → `新規` → `プロジェクト` のインポートを押し、展開したフォルダを指定します。
  そうでない場合は、`Android Studio へようこそ` のページから `既存のAndroid Studio プロジェクトを開く` を押し、展開したフォルダを指定します。

## 初期設定
  するとAndroid studioによるプロジェクトの読み込みが始まるので、何かしら指示があるまで待ちます。
  `the path (ディレクトリ名) does not belong to a directory. Android Studio will use this Android SDK instead:`
  から始まるエラーが出てくる場合がありますが、この場合、メッセージのそれ以降の部分のディレクトリが正しいAndroidSDKのディレクトリになっているか確認してから`OK`を押して下さい。
  数分待つと同期が終了します。途中でGradleの更新の推奨が出てくる場合がありますが、その場合更新をして構いません。
