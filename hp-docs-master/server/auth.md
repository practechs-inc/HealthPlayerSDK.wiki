% REST API for HEALTHPLAYER

## ユーザ管理 API

HP Server に対して、ユーザの登録、抹消、認証、権限管理を行う機能です。
HP Server のサービスを利用するには、ユーザ登録を行った上で、サービスに
ログインすることが必要となります。
一度、認証済ませたユーザは、ヘルスケアデータやブログを記録したり、
HP Server が提供する Web コンテンツを参照したりすることができます。

また、ユーザは他の登録済みユーザに対して、自身のヘルスケアデータやブログ
の参照権限を与えたり、権限を取り消したりすることが可能です。

ユーザ認証については OAuth に対応しており、外部サービスのユーザアカウント
をそのまま HP Server のアカウントとして認識することができます。
OAuth 認証に対応しているプロバイダは、下記の通りです。

* Google
* Yahoo Japan
* Facebook
* Twitter


### ユーザ認証の処理シーケンス

Oauth 認証プロバイダをする場合、しない場合 (すぐ使う場合) それぞれについて、
処理の流れを記すと次のようになります。

<p>
<a href="oauth-sequence-large.png">
<img src="oauth-sequence.png" alt="ユーザ認証のシーケンス図" />
</a>
<br>
(図をクリックすると、拡大表示されます。)
</p>


### POST /v1/auth/regist

#### \[解説\]

Oauth 認証プロバイダを使ってユーザを登録、またはOauth 認証プロバイダと連携済かどうかの判定をします。

ユーザを登録する場合、つぎのような挙動になります。

* 連携済みの HPID があればそれを返却
* 無ければ HPID を新たに作成して返却

連携済か判定する場合、つぎのような挙動になります。

* 連携済みの HPID があればそれを返却
* 連携済みの HPID が無ければエラーを返す

クエリパラメタnot_exist=createを設定していた場合、ユーザ登録を行います。

クエリパラメタnot_exist=errorを設定していた場合、連携すみか判定を行います。

クエリパラメタnot_existは省略可能で、デフォルトの挙動はユーザを登録となります。

OAuth 連携済みユーザが、アプリの再インストールや、機種変更等で再度「新規利用登録フロー」を通る際、OAuth idを手入力することになります。このとき、これまで使っていた HPID と連携させていないものであった場合、「HPID を新たに作成して返却」という挙動になります。その結果、ユーザに「OAuth 認証させたのに、データが無くなっている」という誤解が生じる可能性があります。この誤解が発生しないよう、連携済か判定する処理をつかい、連携していないことをユーザに通知する必要があります。

#### \[クエリパラメタ\]

    not_exist={error|create}                # 省略可能。デフォルトは "create"

#### \[リクエストデータ\]

    {
      "oauth_domain": {{fqdn}},             # OAuth 認証プロバイダの FQDN ("google.com" など)
      "oauth_userid": {{str}},              # OAuth ユーザ ID
      "oauth_secret": {{str}},              # OAuth シークレット
      "keep_login": {{bool}},
      "not_exist": [error|create]
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "secret": {{str}},                    # OAuth シークレット
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden


### POST /v1/auth/migrate

#### \[解説\]

例えばOAuth IDの紐付けを変えたい、別アカウントのデータを移したい、といった要求に応じるため、移行のためのAPIが用意されています。

本APIで想定している移行とは下記の2パターンです。

- OAuth ID への紐付け
    - OAuth ID への紐付けはさらに2パターン存在する
        - Oauth IDと紐付いていなかったアカウント(「すぐに使う」で作成)に対しOauthと紐づける
        - すでに他のOauth IDと紐付いていたアカウントに対し別のOauthと紐づける
- 指定した OAuth ID に紐付いた uid のデータを自分のデータとしてデータ移行する (move)
    - move 元となったユーザは存在するが、データがない状態となる
    - 元々あった自分のデータは破棄される
    - データ移行対象となるコレクションは下記となります
        - data
        - blog
        - fs.files
        - last
        - hist
        - phr
        - dac.point
        - dac.history.point
        - dac.history.coupon
        - badge
        - last
        - count
        - days
        - devices
        - ranking
        - total



#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "userid": {{userid}},                 # ユーザ ID
      "secret": {{str}},                    # 現在のシークレット (パスワード)
      "oauth_domain": {{fqdn}},             # 移行先 Oauth 認証プロバイダの FQDN ("google.com" など)
      "oauth_userid": {{str}},              # 移行先 OAuth ユーザ ID
      "oauth_secret": {{str}},              # 移行先 OAuth シークレット
      "option":[move|ignore]                # moveだと指定した OAuth ID に紐付いた uid のデータを自分のデータとしてデータ移行する (省略可能)
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "secret": {{str}},                    # OAuth シークレット
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 403 : Forbidden
* 409 : Conflict
* 500 : Internal Error


### POST /v1/auth/unregist

#### \[解説\]

ユーザアカウントを削除します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

ローカルアカウントの場合:

    {
      "userid": {{userid}},                 # ユーザ ID
      "secret": {{str}},                    # OAuth シークレット
      "delete": {{bool}}                    # ユーザデータを消去するか否かの指定
    }

OAuth の場合:

    {
      "oauth_domain": {{fqdn}},             # OAuth 認証プロバイダの FQDN ("google.com" など)
      "oauth_userid": {{str}},              # OAuth ユーザ ID
      "oauth_secret": {{str}},              # OAuth シークレット
      "delete": {{bool}}                    # ユーザデータを消去するか否かの指定
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 500 : Internal Error


### POST /v1/auth/login

#### \[解説\]

ログインし、HTTP セッションをオープンします。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

ローカルアカウントの場合:

    {
      "userid": {{userid}},                 # ユーザ ID
      "secret": {{str}},                    # OAuth シークレット
    }

OAuth の場合:

    {
      "oauth_domain": {{fqdn}},             # OAuth 認証プロバイダの FQDN ("google.com" など)
      "oauth_userid": {{str}},              # OAuth ユーザ ID
      "oauth_secret": {{str}},              # OAuth シークレット
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "scope": [ {{scope}}, ...]            # スコープ
      "cookies": [                          # クッキー
        {
          "name": {{str}},                  # 名
          "value": {{str}},                 # 値
          "domain": {{str}},                # ドメイン [省略可]
          "path": {{str}},                  # パス [省略可]
          "expire": {{str}},                # 有効期限 [省略可]
        },
        ....                                # クッキー (件数分だけ繰り返し)
      ]
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 403 : Forbidden
* 500 : Internal Error


### GET /v1/auth/logout

#### \[解説\]

ログアウトして、HTTP セッションをクローズします。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
    }

#### \[ステータスコード\]

* 200 : OK


### POST /v1/auth/permit

#### \[解説\]

アクセスキーを、別のユーザに与えることを許可します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "userid": {{userid}},                 # ユーザ ID
      "secret": {{str}},                    # OAuth シークレット
      "target": {{userid}},                 # 別のユーザ ID
	  "targetcode": {{str}},                # 別のユーザの開示用ID
      "scope": [ {{scope}}, ... ],          # スコープ
      "expire": {{int}},      　             # 有効日数
     }

 target とtargetcodeは排他的に使用可能（どちらか必須）
 
#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "target": {{userid}},                 # 別のユーザ ID
      "scope": [ {{scope}}, ... ],          # スコープ
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 500 : Internal Error


### POST /v1/auth/revoke

#### \[解説\]

アクセスキーを取り消します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "userid": {{userid}},                 # ユーザ ID
      "secret": {{str}},                    # OAuth シークレット
      "target": {{userid}},                 # アクセスキー所有者のユーザID
      "owner" : {{userid}}                  # アクセス権限オーナのユーザID
     }
     * targetとownerはどちらか一方を指定する
     
#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "target": {{userid}},                 # アクセスキー所有者のユーザID
      "owner" : {{userid}}                  # アクセス権限オーナのユーザID
    }
    *リクエストで指定したtargetまたはownerが返却される

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 500 : Internal Error


### POST /v1/auth/info

#### \[解説\]

全アクセスキーの情報を取得します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "userid": {{userid}},                 # ユーザ ID
      "secret": {{str}},                    # OAuth シークレット
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "count":  {{int}},                    # エントリ件数
      "entries":                            # キーのエントリ
      [
        {
          "type": {{int}},                  # 1: エクスポートしたキー、2: インポートしたキー
          "userid": {{userid}},             # ユーザ ID
          "target": {{userid}},             # タイトル
          "scope": [ {{scope}}, ... ],      # スコープ
          "mtime": {{datetime}},            # 登録日時
          "expire": {{datetime}},           # 有効期限 [省略可]
        },
        ...                                 # 件数分だけ繰り返し
      ],
      "publicinfos":                        # ユーザに関する公開情報
      [
        {
          "userid": {{userid}},             # ユーザ ID
          "name": {{str}},                  # 名前
          "title": {{str}},                 # タイトル
          "icon": {{url}},                  # アイコンの URI
          "type": {{usertype}},             # ユーザー種別 [省略可]
        },
        ...                                 # 件数分だけ繰り返し
      ],
    }


#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 403 : Forbidden
* 500 : Internal Error


### GET /v1/auth/status

#### \[解説\]

このAPIにアクセスしたユーザの連携先を取得する。
複数ある場合は登録日の降順で表示する。
結果を先頭からN件に絞り表示する場合はURLパラメータでlimit=N (Nは整数)を指定する。
(limit=1の場合は最新の登録された連携先が表示されることになる)

#### \[クエリパラメタ\]

* limit={{int}}

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      status: {{status}},                   # API の実行結果
      count: {{int}},                       # 本レスポンスデータで返すエントリ件数
      "entries":[
        {
            "date": {{datetime}},           # 登録日
            "domain":  {{fqdn}},            # OAuth 認証プロバイダの FQDN ("google.com" など)
            "appid": {{str}}                # アプリケーション ID
        },
         .... ]
    }


#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request                         # limit以外のパラメータを指定した、limit=数値以外を指定した、limitに負数または0を指定した
* 403 : Forbidden                           # 認証に失敗した


### POST /v1/token/request

#### \[解説\]

HP Server から OAuth 認証プロバイダに対して、リクエストトークンの発行
を要求します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "scope": [ {{scope}}, ... ],          # スコープ [省略可]
      "expire": {{int}},      f             # 有効日数 [省略可]
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "token": {{str}},                     # リクエストトークン
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 500 : Internal Error


### POST /v1/token/access

#### \[解説\]

OAuth 認証プロバイダの発行したリクエストトークンを、クライアントから
HP Server に通知します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "token": {{str}},                     # リクエストトークン
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
                                            # 注: "USED" (既に使用中) も成功として扱うこと
      "userid": {{userid}},                 # ユーザ ID
      "scope": [ {{scope}}, ... ],          # スコープ
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 500 : Internal Error


### GET /oauth/list

#### \[解説\]

対応している、OAuth 認証プロバイダの一覧を取得する。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

  [
    {
     "title": {{str}},                      # 認証プロバイダ名
     "domain": {{fqdn}},                    # 認証プロバイダのドメイン名
    },
    ...                                     # 件数分だけ繰り返し
  ]

#### \[ステータスコード\]

* 200 : OK

### GET /oauth/login/{{fqdn}}

#### \[解説\]

OAuth 認証プロバイダを介して、ログインします。
URI の {{fqdn}} には OAuth 認証プロバイダのドメイン名 ("google.com" 等) を
指定します。

#### \[クエリパラメタ\]

    appid={{appid}}                         # アプリケーション ID
    display={page|touch}                    # アプリケーションのディスプレイサイズ
                                            #   "page": PC サイズ、"touch": モバイル機器サイズ
    redirect={{pathname}}                   # リダイレクト先のパス
    action={login|regist|unregist}          # アクション
                                            #   "login": ログイン、"regist": 登録、"unregist": 退会
    keep_login={0|1}                        # アクションが "login"、"regist" の場合のみ有効
                                            #   "1" なら、シークレットの有効期限が無期限になる。
    force_delete={0|1}                      # アクションが "unregist" の場合のみ有効
                                            #   "1" なら、ユーザのデータを消去する。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

なし。

#### \[ステータスコード\]

* 302 : Found
* 404 : Not Found


### GET /oauth/create

#### \[解説\]

OAuth 認証プロバイダを介さず、ローカルにユーザの登録を行います。

#### \[クエリパラメタ\]

    appid={{appid}}                         # アプリケーション ID
                                            #    (デフォルトは無し)
    redirect={{pathname}}                   # リダイレクト先のパス
                                            #    (デフォルトは無し)
    keep_login={0|1}                        # アクションが "login"、"regist" の場合のみ有効
                                            #   "1" なら、シークレットの有効期                                             #    (デフォルトは "0")
限が無期限になる。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

クエリパラメタに appid (アプリケーション ID) が指定された場合は、
HTTP レスポンスに Location ヘッダフィールドが付加され、リダイレクト先と
して以下の URI が指示される。

    http://{{appid}}@localhost/?oauth_domain=&oauth_user=&oauth_secret

appid が指定されなかった場合は、以下のページにリダイレクトされる。
ここで、{{pathname}} はクエリパラメタ redirect の指定値である。

    https://app.healthplyaer.com/{{pathname}}

#### \[ステータスコード\]

* 302 : Found
* 500 : Internal Error



## 証明書ベースの認証 API

HP Server に対して、SSL クライアント証明書によるログイン認証を行う機能です。
本 API を利用する場合、クライアント側に適切な SSL 証明書がインストールされている
必要があります。


### POST /v1/ssl/login

#### \[解説\]

SSL クライアント証明書に基づくログイン認証を実行します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "scope": [ {{scope}}, ... ],          # 割り当て済みの scope
      "cookies": [                          # 使用可能なクッキー
        {
          "name": {{str}},
          "value": {{str}},
          "_domain_": {{str}},
          "_path_": {{str}},
          "_expire_": {{str}}
        }, ...
      ]
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 403 : Forbidden
* 500 : Internal Error


