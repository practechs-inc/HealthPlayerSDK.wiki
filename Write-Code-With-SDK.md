# SDKを利用したアプリの作成

## Introduction

ここでは, 実際にAndroid のアプリケーションでデバイスからデータを取得するために必要なコードについて順に説明します。
実際のアプリのコードを確認して下さい。

### ModelManager の初期化

> ユーザの Healthcare data へのアクセスを行うための API クラスです。 ユーザ作成(createUser) を除き、全てのインターフェースはHEALTHPLAYER Framework へのログインを行う必要があります。 インターネットへの接続性がない場合には、オフラインモードで動作します。 (単一の端末でのみ利用している場合はペナルティはありませんが、 他の端末から同一 ID でログインした際、最新のデータを共有できません。 データの登録・更新時間によってはデータの上書きがされる場合があります。) ユーザ作成にはインターネットへの接続が必須です。

この仕様に基づき、使いたいActivityやFragmentの `onCreate` 内で初期化の処理を行います.
SDKの関数を利用するには基本的にサーバーとの通信による認証が必須であるので、以下のログイン処理を行います。
はじめに、以下のメソッドを実行します。

1. ModelManager#init
2. ModelManager#registerLicence
3. ModelManager#login

ここまでが必須になります。

![How to Login](https://github.com/practechs-inc/HealthPlayerSDK/blob/master/docs/statics/MainActivity_callLogin.png)

初回起動時等にUserProfile(ユーザーの基本情報)を登録するには上記の後に

4. ModelManager#setProfile(UserProfileEntity)

を利用します。

### Write code to get data from device

デバイスからのデータは直接デバイスにアクセスするのではなく、アプリ内のSQLiteにアクセスする事で取得します.
こちらのデータも自動的にサーバーと同期処理を行い、これが成功した場合自動的に処理されます。

基本的に、デバイスからのデータは DeviceManager を用いて扱います. デバイスをAndroid端末と通信可能な状態にした後(ペアリング等完了後), invokeBluetooth や invokeNFC 等の 関数を実行すると、待受状態となり、自動的にSDKを通してHealth Playerのアプリ(DeviceManager)にデータが送信された後、 Android内のSQLiteに保存されます. acquireHealthcareDataでこのDB内のデータを取得する事が出来ます.

SDK 概要 より

> ヘルスケアデータの登録/更新: storeHealthcareData 現在ログイン中のユーザのヘルスケアデータを登録/更新することができます。 更新する際は、後述する “ヘルスケアデータの取得” を利用してデータを取得し、その データに対する更新を行う必要があります。 ヘルスケアデータの取得: acquireHealthcareData 現在ログイン中のユーザのヘルスケアデータを取得することができます。

以下にBluetoothでの例を示します.
Bluetoothで通信をする場合, 対象デバイスをAndroid端末とペアリングして利用します.

![How to get data](https://github.com/practechs-inc/HealthPlayerSDK/blob/master/docs/statics/sdk_sequence2.png)

1. 上記ModelManagerでの初期化を行う.
2. DeviceManager#init を onCreate等で行う.

3. DeviceManager#invokeBluetooth で Android端末を受信待機の状態にする.

4. デバイスでデータを測定すると、その時に(Androidの端末との通信が成功した場合)、SDKを通じてAndroid端末内のアプリのSQLiteに保存される(要確認).
5. `DeviceManager#acquireHealthcareData` で該当端末のデータを取得する.