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
   :lines: 43-65, 93

初回起動時等にUserProfile(ユーザーの基本情報)を登録するには上記の後に

4. ModelManager#setProfile(UserProfileEntity)

を行って下さい.

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :linenos:
   :lines: 78-92, 94, 100-109

************************************
Write code to get data from device
************************************
DeviceObserver に対しいわゆるイベントドリブン方式でデータが送信されます.
以下にBluetoothでの例を示します.
NFCでの通信も基本的に同じような処理ですが、関数名が異なっている等、若干の差異がありますので
`こちらのリファレンス <../../../hp-docs-master/sdk-summary.html#sdk_api_device_combination>`_ を参照してください.
Bluetoothで通信をする場合, 対象デバイスをAndroid端末とペアリングして利用します.

1. 上記ModelManagerでの初期化を行う.
2. DeviceManager#init を onCreate等で行う.

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :lines: 66,67

3. DeviceManager#invokeBluetooth で デバイスとAndroid端末を接続する.

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :lines: 136,138

**************************
Sample code
**************************

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :linenos:
