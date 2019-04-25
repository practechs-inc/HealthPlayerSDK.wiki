.. healthplayer documentation master file, created by
   sphinx-quickstart on Mon Apr 22 09:51:46 2019.
   You can adapt this file completely to your liking, but it should at least
   contain the root `toctree` directive.

########################################
Tutorial with sample
########################################

**************************
Introduction
**************************

ここでは, 実際にAndroid App でデバイスからデータを取得するために必要なコードについて順に説明します.
Sample App や :doc:`about_using_sdk` も参考にして下さい.

**************************
Write code to use sdk
**************************

使いたいActivityやFragmentの `onCreate` 内で初期化の処理を行います.

1. ModelManager#init
2. ModelManager#registerLicence
3. ModelManager#login

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :linenos:
   :lines: 37, 38, 54-59, 62-70, 89

初回起動時等にUserProfile(ユーザーの基本情報)を登録するには上記の後に

4. ModelManager#setProfile(UserProfileEntity)

を行って下さい.

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :linenos:
   :lines: 72-83, 90, 96-105


************************************
Write code to get data from device
************************************
デバイスからのデータは直接デバイスにアクセスするのではなく、アプリ内のSQLiteにアクセスする事で取得します.
具体的な仕組みは :doc:`about_using_sdk` にもありますのでそちらもご参考にして下さい.
以下にBluetoothでの例を示します.
NFCでの通信も基本的に同じような処理ですが、関数名が異なっている等、若干の差異がありますので
`こちらのリファレンス <../../../hp-docs-master/sdk-summary.html#sdk_api_device_combination>`_ を参照してください.
Bluetoothで通信をする場合, 対象デバイスをAndroid端末とペアリングして利用します.

1. 上記ModelManagerでの初期化を行う.
2. DeviceManager#init を onCreate等で行う.

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :lines: 60, 61

3. DeviceManager#invokeBluetooth で Android端末を受信待機の状態にする.

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :lines: 130, 132

4. デバイスでデータを測定すると、その時に(Androidの端末との通信が成功した場合)、SDKを通じてAndroid端末内のアプリのSQLiteに保存される.
5. `DeviceManager#acquireHealthcareData` で該当端末のデータを取得する.

**************************
Sample code
**************************

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :linenos:
