.. healthplayer documentation master file, created by
   sphinx-quickstart on Mon Apr 22 09:51:46 2019.
   You can adapt this file completely to your liking, but it should at least
   contain the root `toctree` directive.

#################################################################
Androidでの開発に関連する項目についての諸注意
#################################################################

`SDK 概要 <../../../hp-docs-master/sdk-summary.html>`_ 等から開発において、主に必要な注意及び概念を記載しています.
具体的な項目はそちらも参考にして下さい.

**************************
ModelManageの初期化
**************************

SDK 概要 より

  ユーザの Healthcare data へのアクセスを行うための API クラスです。
  ユーザ作成(createUser) を除き、全てのインターフェースは HEALTHPLAYER Framework へのログインを行う必要があります。
  インターネットへの接続性がない場合には、オフラインモードで動作します。
  (単一の端末でのみ利用している場合はペナルティはありませんが、 他の端末から同一 ID でログインした際、最新のデータを共有できません。 データの登録・更新時間によってはデータの上書きがされる場合があります。)
  ユーザ作成にはインターネットへの接続が必須です

.. image:: /_static/images/sdk_sequence1.png
   :alt: ModelManagerを用いて初期化する時のシーケンス図

参考: `SDK 概要 sdk利用シーケンス概要 <../../../hp-docs-master/sdk-summary.html#sdk利用シーケンス概要>`_

********************************************
DeviceManager と デバイス からのデータの取得
********************************************
基本的に、デバイスからのデータは DeviceManager を用いて扱います.
デバイスをAndroid端末と通信可能な状態にした後(ペアリング等完了後), `invokeBluetooth` や `invokeNFC`  等の
関数を実行すると、待受状態となり、自動的にSDKを通してHealth Playerのアプリ(DeviceManager)にデータが送信された後、
Android内のSQLiteに保存されます.
acquireHealthcareDataでこのDB内のデータを取得する事が出来ます.

SDK 概要 より

   ヘルスケアデータの登録/更新: storeHealthcareData
   現在ログイン中のユーザのヘルスケアデータを登録/更新することができます。 更新する際は、後述する “ヘルスケアデータの取得” を利用してデータを取得し、その データに対する更新を行う必要があります。
   ヘルスケアデータの取得: acquireHealthcareData
   現在ログイン中のユーザのヘルスケアデータを取得することができます。

.. image:: /_static/images/sdk_sequence2.png
   :alt: ModelManagerを用いて初期化する時のシーケンス図

参考: `SDK 概要 sdk利用シーケンス概要 <../../../hp-docs-master/sdk-summary.html#sdk利用シーケンス概要>`_
