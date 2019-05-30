# SDKを利用したアプリの作成

## Introduction

ここでは, 実際にAndroid のアプリケーションでデバイスからデータを取得するために必要なコードについて順に説明します。
実際のアプリのコードを確認して下さい。

### Write code to use sdk

使いたいActivityやFragmentの `onCreate` 内で初期化の処理を行います.

1. ModelManager#init
2. ModelManager#registerLicence
3. ModelManager#login

初回起動時等にUserProfile(ユーザーの基本情報)を登録するには上記の後に

4. ModelManager#setProfile(UserProfileEntity)

を行って下さい.

### Write code to get data from device

デバイスからのデータは直接デバイスにアクセスするのではなく、アプリ内のSQLiteにアクセスする事で取得します.

以下にBluetoothでの例を示します.
Bluetoothで通信をする場合, 対象デバイスをAndroid端末とペアリングして利用します.

1. 上記ModelManagerでの初期化を行う.
2. DeviceManager#init を onCreate等で行う.

3. DeviceManager#invokeBluetooth で Android端末を受信待機の状態にする.

4. デバイスでデータを測定すると、その時に(Androidの端末との通信が成功した場合)、SDKを通じてAndroid端末内のアプリのSQLiteに保存される.
5. `DeviceManager#acquireHealthcareData` で該当端末のデータを取得する.