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
   :lines: 78-92, 100-109

************************************
Write code to get data from device
************************************


**************************
Sample code
**************************

.. literalinclude:: /_static/samples/MainActivity.java
   :language: java
   :linenos:
