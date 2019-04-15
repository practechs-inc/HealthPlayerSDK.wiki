% REST API for HEALTHPLAYER

## プッシュ通知 API

HP Server からのプッシュ通知を登録、解除する機能です。
HP Server にトークンを登録することで、クライアントに対してプッシュ通知を
実施することができます。

現在、Android (GCM)、iOS (APNs) のプッシュ通知に対応しており、
デバイストークンが登録されたクライアントに対して、任意のタイミングで
プッシュ通知を配信することが可能です。

## コレクション

本APIはnotifyコレクションを使用します。notifyコレクションは次のような構成になっています。

<pre>{
        "_id" : {{oid}},
        "domain" : {{fqdn}},    # 登録対象サービスの FQDN
        "userid" : {{userid}},  # ユーザ ID
        "token" : {{str}},      # プッシュ通知登録用のデバイストークン
        "mtime" : {{datetime}}  # 更新日時
}</pre>


### POST /v1/notify/subscribe

#### \[解説\]

プッシュ通知を登録します。

APIを実行したユーザのユーザid、リクエストで指定されたドメイン、トークンに合致するデータがあれば削除してから登録しなおされます

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "domain": {{fqdn}},                   # 登録対象サービスの FQDN
                                            # ("apple.com" か "google.com")
      "token": {{str}},                     # プッシュ通知登録用のデバイストークン
      "appid": {{appid}},                   # アプリケーション ID [省略可]
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
    * リクエストボディのデータ形式が不正
    * リクエストボディのデータが空
    * リクエストデータにdomainがない
    * リクエストデータにdomainが空文字
    * リクエストデータにtokenがない
    * リクエストデータにtokenが空文字
    * リクエストデータのdomainが文字列でない
    * リクエストデータのtokenが文字列でない
* 401 : Unauthorized
    * 認証に失敗した
* 403 : Forbidden
* 500 : Internal Error


### POST /v1/notify/unsubscribe

#### \[解説\]

プッシュ通知を解除します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "domain": {{fqdn}},                   # 登録対象サービスの FQDN
                                            # ("apple.com" か "google.com")
      "token": {{str}},                     # プッシュ通知登録用のデバイストークン
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
    * リクエストボディのデータ形式が不正
    * リクエストボディのデータが空
    * リクエストデータにdomainがない
    * リクエストデータにdomainが空文字
    * リクエストデータにtokenがない
    * リクエストデータにtokenが空文字
    * リクエストデータのdomainが文字列でない
    * リクエストデータのtokenが文字列でない
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
    *  削除対象のデータが見つからない
* 500 : Internal Error
