.. healthplayer documentation master file, created by
   sphinx-quickstart on Mon Apr 22 09:51:46 2019.
   You can adapt this file completely to your liking, but it should at least
   contain the root `toctree` directive.

########################################
Tutorial
########################################

**************************
Introduction
**************************

ここでは, 実際にAndroid App でデバイスからデータを取得するために必要なコードについて順に説明します.
Sample Appも参考にして下さい.

**************************
Sample code
**************************
.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :linenos:

**************************
Write code to use sdk
**************************

ModelManager
=============
SDK 概要 より

  ユーザの Healthcare data へのアクセスを行うための API クラスです。
  ユーザ作成(createUser) を除き、全てのインターフェースは HEALTHPLAYER Framework へのログインを行う必要があります。
  インターネットへの接続性がない場合には、オフラインモードで動作します。
  (単一の端末でのみ利用している場合はペナルティはありませんが、 他の端末から同一 ID でログインした際、最新のデータを共有できません。 データの登録・更新時間によってはデータの上書きがされる場合があります。)
  ユーザ作成にはインターネットへの接続が必須です

HealthPlayerのデバイスを利用するには, 基本的にユーザー登録が必須となります.
その管理をするのが ModelManager Class です.
ですので, HealthPlayer classのインスタンスを作るのが必須となります.

************************************
Write code to get data from device
************************************


