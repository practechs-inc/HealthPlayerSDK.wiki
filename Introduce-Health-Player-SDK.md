# Install
## First step for Use SDK
### Requirement

- jdk 7 or 8 (Recommend Oracle JDK)
- adk
- Health Player SDK
  - devicemanager-release.aar
  - modelmanager-release.aar
- Health Player 利用のための認証コード(後述)
- 対応デバイス

### APIのコードの取得
HealthPlayerのSDKを利用する場合、HealthPlayer専用のWeb API サーバーとの通信が必須となっています。
基本的にはPractechs Inc のサーバーと通信を行うはずですので、Practechsの方に取得したい旨を伝えて下さい。
サーバーへのアクセスを認証するための文字列と利用するためのパッケージ名を確認することが出来ます。

### 使い方
1. `Android studio` や `Intelli J` で新規のAndroidのプロジェクトを作ります。
この時、Androidのバージョンが最低のAndroidのバージョンナンバーが16以上であるようにしてください。
また、アプリの新規作成時、メインのパッケージ名を指定する部分があります。
この部分には上記APIアクセス用コードの取得で指定されたパッケージ名を指定して下さい。
こちらが異なるとAPI用のコード自体が正しくても正常に認証されません。
これ以外に関してはGoogleによるAndroidの公式ドキュメントや市販のAndroidの本等の基本的な手順に従うだけで結構です。

2. これ以降の手順では、自動生成されたAndroidのアプリにSDKを導入します。
SDKの `devicemanager-release.aar` と `modelmanager-release.aar` を 利用したいModuleの `libs` (通常は `app/libs`) フォルダにコピーします。

3. Androidアプリのマニフェストを変更します。
  - Bulid.gradle の設定
    アプリのパッケージ側のBuild.gradle(通常ならapp/build.gradle)に導入したいAARを認識させます。
    dependenciesの
    ```
    implementation fileTree(dir: 'libs', include: ['*.jar'])
    ```
    の記述を以下に変更します。
    ```
    implementation fileTree(dir: 'libs', include: ['*.jar','*.aar'])
    ```
    これにより各モジュールのlibs/以下の.aarファイルが認識され、コンパイル時に含まれるようになります。
    `include` の中の配列の部分を実際のファイル名にしても構いません。
  - AndroidManifest.xml の設定
    AndroidアプリでSDKを利用する時に使用する権限を設定します。
    まず、ModelManagerの利用について必要な設定を記入します。
    DeviceManagerもModelManagerに依存している為、こちらの設定は必須になります。
    モジュール配下の `src/main/AndroidManifest.xml` の `<Manifest>`, `</Manifest>`で囲まれた部分の内側に以下の設定を記載します。
    ```
    <!--  model manager-->
      <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
      <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
      <uses-permission android:name="android.permission.INTERNET" />
      <uses-permission android:name="android.permission.WAKE_LOCK" />
      <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
      <uses-permission android:name="android.permission.CHANGE_NETWORK_STATE" />
      <uses-permission android:name="android.permission.GET_ACCOUNTS" />
      <uses-permission android:name="android.permission.USE_CREDENTIALS" />
    ```
    続いて、DeviceManager の設定です。
    Bluetoothを利用してデバイスと通信する場合、
    ```
      <!--  device manager  -->
      <uses-permission android:name="android.permission.BLUETOOTH" />
      <uses-permission android:name="android.permission.BLUETOOTH_ADMIN" />
    ```
    を上記ModelManagerの設定に続いて記入します。
    このように、利用する機能によって以下の設定をそれぞれ必要に応じて追加して下さい。
    

以上で導入は完了です.

また、Androidの端末の `設定` から必要に応じてBluetoothで対応デバイスとペアリングを行って下さい。
こちらに関しては各デバイスの取扱説明書及びデバイスの開発メーカーの説明を参考にして下さい。