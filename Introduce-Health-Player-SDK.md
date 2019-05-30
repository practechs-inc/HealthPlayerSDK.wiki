# Install
## First step for Use SDK
### Requirement

- jdk 7 or 8 (Recommend Oracle JDK)
- adk
- Health Player SDK
  - devicemanager-release.aar
  - modelmanager-release.aar
- 対応デバイス

### 使い方
1. `Android studio` や `Intelli J` で新規のAndroidのプロジェクトを作ります。
この時、Androidのバージョンが最低のAndroidのバージョンナンバーが16以上であるようにしてください。
こちらに関してはGoogleによるAndroidの公式ドキュメントや市販のAndroidの本等の基本的な手順に従うだけで結構です。
2. これ以降の手順では、自動生成されたAndroidのアプリにSDKを導入します。
SDKの `devicemanager-release.aar` と `modelmanager-release.aar` を 利用したいModuleの `libs` (通常は `app/libs`) フォルダにコピーします。
3


以上で導入は完了です.

また、Androidの端末の `設定` から必要に応じてBluetoothで対応デバイスとペアリングを行って下さい。
こちらに関しては各デバイスの取扱説明書及びデバイスの開発メーカーの説明を参考にして下さい。