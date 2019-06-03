# SDKの導入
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
基本的にはPractechs Inc のサーバーと通信を行いますで、弊社の担当者に取得したい旨を伝えて下さい。
アプリ作成時のJavaのパッケージ名に合わせてコードを発行するため、SDKを利用する処理を記載するjavaパッケージの名前をお伝え下さい。

### 使い方
1. `Android studio` や `Intelli J` で新規のAndroidのプロジェクトを作ります。
この時、Androidのバージョンが最低のAndroidのバージョンナンバーが16以上であるようにして下さい。
上記の通り、SDKの関数を利用するパッケージ名は 弊社にお伝えいただいたものと同じものにして下さい。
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

    |       機能      |設定対象カテゴリ| 設定対象項目 |
    |:---------------:|:-----------:|:------------|
    | 歩数及び活動量の計測 | receiver| net.healthplayer.sdk.BootReceiver  |
    | 歩数及び活動量の計測 | + intent filter | + android.intent.action.BOOT_COMPLETED |
    | 歩数及び活動量の計測 | receiver	| net.healthplayer.sdk.UpdateReceiver |
    | 歩数及び活動量の計測 | + intent filter | + android.intent.action.MY_PACKAGE_REPLACED |
    | 歩数及び活動量の計測 | service	| net.healthplayer.sdk.acceleration.AccelerationSensor |
    | 歩数及び活動量の計測 | service	| net.healthplayer.sdk.acceleration.KitkatStepCounterService |
    | 歩数及び活動量の計測 | receiver	| net.healthplayer.sdk.acceleration.KitkatStepCounterAlarmReceiver |
    | 歩数及び活動量の計測 | permission | android.permission.WAKE_LOCK |
    | 歩数及び活動量の計測 | permission | android.permission.GET_TASKS |
    | 位置情報の利用 | receiver | net.healthplayer.sdk.BootReceiver |
    | 位置情報の利用 | + intent filter | + android.intent.action.BOOT_COMPLETED |
    | 位置情報の利用 | receiver | net.healthplayer.sdk.UpdateReceiver |
    | 位置情報の利用 | + intent filter | + android.intent.action.MY_PACKAGE_REPLACED |
    | 位置情報の利用 | service | net.healthplayer.sdk.gps.GPS |
    | 位置情報の利用 | permission	| android.permission.ACCESS_FINE_LOCATION |
    | 位置情報の利用 | permission | android.permission.ACCESS_COARSE_LOCATION |
    | ヘルスケアデバイスからのデータ取得 | service | com.felicanetworks.mfc.Felica |
    | ヘルスケアデバイスからのデータ取得 | service | com.felicanetworks.mfc.FSC |
    | ヘルスケアデバイスからのデータ取得 | permission	| android.permission.NFC |
    | ヘルスケアデバイスからのデータ取得 | permission | com.felicanetworks.mfc.permission.MFC_ACCESS |
    | ヘルスケアデバイスからのデータ取得 | permission	| android.permission.BLUETOOTH |
    | ヘルスケアデバイスからのデータ取得 | permission | android.permission.BLUETOOTH_ADMIN |

以上で導入は完了です.

また、Androidの端末の `設定` から必要に応じてBluetoothで対応デバイスとペアリングを行って下さい。
こちらに関しては各デバイスの取扱説明書及びデバイスの開発メーカーの説明を参考にして下さい。
Android端末のBluetoothの設定の操作については、各端末毎に差異がありますので、各自の端末の説明書やHP等をご確認下さい。
基本的には、 `設定` アプリ内の通信関連の設定ないし接続済みの端末の設定のところにございます。
