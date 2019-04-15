% REST API for HEALTHPLAYER

## ヘルスケアデータ管理 API

ユーザの、日々更新されるヘルスケアデータを管理するための機能です。
任意のタイミングで、ユーザのヘルスケアデータを追加、更新、削除することが
できます。

HEALTHPLAYER は、表:[ヘルスケアデータ種別](../sdk-summary.html#kindunit_table)に示す
ヘルスケアデータを扱うことが可能です。
今後、ユーザの要望に応じて拡張することを想定しています。

ヘルスケアデータ記録時には、値、単位、日時、入力デバイスを指定する必要が
あります。
また、ヘルスケアデータには、位置情報などの付加情報を付与することができます。


### POST /v1/data/{{userid}}/{{kind}}

#### \[解説\]

ヘルスケアデータを登録します。
URI の {{userid}} には処理対象のユーザ ID を、{{kind}} には登録したい
ヘルスケアデータの種別を、それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    [
      {
        "value": [ {{float}}, .. ],         # ヘルスケアデータの値
        "unit": {{str}},                    # "value" の単位
        "date": {{datetime}},               # 登録日時
        "device": {{devid}},                # ヘルスケアデバイス
        "interval": {{term}},               # 間隔 [省略可]
        "duration": {{term}},               # 期間 [省略可]
        "location": {{location}},           # 緯度・経度 [省略可]
        "near": {{str}},                    # 位置情報 [省略可]
        "xid": [ {{oid}}, ... ],            # 内部使用 OID [省略可]
        "x-###": {{str}},                   # オプションデータ [省略可]
        ...                                 # (オプションデータ [省略可])
      },
      ...                                   # 件数分だけ繰り返し
    ]

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "kind": {{kind}},                     # ヘルスケアデータ種別
      "mtime": {{datetime}},                # 更新日時
      "count": {{int}},                     # 登録したヘルスケアデータの件数
      "rid": [ {{oid}}, ...  ]              # 登録したヘルスケアデータの OID
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden


### GET /v1/data/{{userid}}/{{kind}}

#### \[解説\]

ヘルスケアデータを検索し、条件に合致したものを取得します。
URI の {{userid}} には処理対象のユーザ ID を、{{kind}} には取得したい
ヘルスケアデータの種別を、それぞれ指定します。
ヘルスケアデータは、登録日時の早い順に整列して返されます。

#### \[クエリパラメタ\]

    key={mtime|date}                        # 検索キー (デフォルトは "mtime")
                                            #  "mtime": HP Server 上へ登録された日時
                                            #  "date": クライアントが申告した登録日時
    device={{devid}}                        # 指定したヘルスケアデバイスの登録データを検索対象にする
                                            # (省略時は、任意のヘルスケアデバイス)
    bTime={{datetime}}                      # 指定日時以後のデータを検索対象にする
                                            # (省略時は、日付指定なし)
    eTime={{datetime}}                      # 指定日以前のデータを検索対象にする
                                            # (省略時は、日付指定なし)
    skip={{int}}                            # 先頭から指定件数分を飛ばして、その次からのデータを返却するよう指示
                                            # (デフォルトは 0)
    limit={{int}}                           # 返却されるデータ件数の上限を指定
                                            # (デフォルトは件数上限なし)

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "kind": {{kind}},                     # ヘルスケアデータ種別
      "count": {{int}},                     # 本レスポンスデータで返すヘルスケアデータ件数
      "entries":                            # 検索で見つかったヘルスケアデータ
      [
        {
          "value": [ {{float}}, .. ],       # 値
          "unit": {{str}},                  # 単位
          "date": {{datetime}},             # 登録日時
          "device": {{str}},                # ヘルスケアデバイス
          "interval": {{term}},             # 間隔 [省略可]
          "duration": {{term}},             # 期間 [省略可]
          "location": {{location}},         # 緯度・経度 [省略可]
          "near": {{str}},                  # 位置情報 [省略可]
          "xid": [ {{oid}}, ... ],          # 内部使用 OID [省略可]
          "x-###": {{str}},                 # オプションデータ [省略可]
          ...                               # (オプションデータ [省略可])
          "rid": {{oid}},                   # ヘルスケアデータの OID
          "mtime": {{datetime}},            # 更新日時
        },
        ...                                 # 件数分だけ繰り返し
      ]
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### GET /v1/data/{{userid}}/{{kind}}/{{oid}}

#### \[解説\]

ヘルスケアデータを取得します。
URI の {{userid}} には処理対象のユーザ ID を、{{kind}} には取得したい
ヘルスケアデータの種別を、{{oid}} には取得したいヘルスケアデータの OID 
(登録時のレスポンスデータで "rid" と表される OID) を、それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "kind": {{kind}},                     # ヘルスケアデータ種別
      "count": {{int}},                     # 本レスポンスデータで返すヘルスケアデータ件数
      "entries":                            # 検索で見つかったヘルスケアデータ
      [
        {
          "value": [ {{float}}, .. ],       # 値
          "unit": {{str}},                  # 単位
          "date": {{datetime}},             # 登録日時
          "device": {{str}},                # ヘルスケアデバイス
          "interval": {{term}},             # 間隔 [省略可]
          "duration": {{term}},             # 期間 [省略可]
          "location": {{location}},         # 緯度・経度 [省略可]
          "near": {{str}},                  # 位置情報 [省略可]
          "xid": [ {{oid}}, ... ],          # 内部使用 OID [省略可]
          "x-###": {{str}},                 # オプションデータ [省略可]
          ...                               # (オプションデータ [省略可])
          "rid": {{oid}},                   # ヘルスケアデータの OID
          "mtime": {{datetime}},            # 更新日時
        },
      ]
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### PUT /v1/data/{{userid}}/{{kind}}

#### \[解説\]

ヘルスケアデータを更新します。
URI の {{userid}} には処理対象のユーザ ID を、{{kind}} には更新したい
ヘルスケアデータの種別を、それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    [
      {
        "rid": {{oid}},                     # 更新するヘルスケアデータの OID
        "value": [ {{float}}, .. ],         # 値
        "unit": {{str}},                    # 単位
        "date": {{datetime}},               # 登録日時 [省略可]
        "device": {{str}}                   # ヘルスケアデバイス [省略可]
        "location": {{location}},           # 緯度・経度 [省略可]
        "near": {{str}},                    # 位置情報 [省略可]
        "xid": [ {{oid}}, ... ],            # 内部使用 OID [省略可]
        "x-###": {{str}},                   # オプションデータ [省略可]
        ...,                                # (オプションデータ [省略可])
      },
      ...                                   # 件数分だけ繰り返し
    ]

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "kind": {{kind}},                     # ヘルスケアデータ種別
      "count": {{int}},                     # 更新したヘルスケアデータの件数
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### PUT /v1/data/{{userid}}/{{kind}}/{{oid}}

#### \[解説\]

ヘルスケアデータを更新します。
URI の {{userid}} には処理対象のユーザ ID を、{{kind}} には更新したい
ヘルスケアデータの種別を、{{oid}} には更新したいヘルスケアデータの OID 
(登録時のレスポンスデータで "rid" と表される OID) をそれぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "value": [ {{float}}, .. ],           # 値
      "unit": {{str}},                      # 単位
      "date": {{datetime}},                 # 登録日時 [省略可]
      "device": {{str}}                     # ヘルスケアデバイス [省略可]
      "location": {{location}},             # 緯度・経度 [省略可]
      "near": {{str}},                      # 位置情報 [省略可]
      "xid": [ {{oid}}, ... ],              # 内部使用 OID [省略可]
      "x-###": {{str}},                     # オプションデータ [省略可]
      ...,                                  # (オプションデータ [省略可])
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "kind": {{kind}},                     # ヘルスケアデータ種別
      "count": {{int}},                     # 更新したヘルスケアデータの件数
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### DELETE /v1/data/{{userid}}/{{kind}}

#### \[解説\]

ヘルスケアデータを削除します。
URI の {{userid}} には処理対象のユーザ ID を、{{kind}} には削除したい
ヘルスケアデータの種別を、それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    [
      {{oid}}, ...                          # 削除するヘルスケアデータの OID
    ]

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "kind": {{kind}},                     # ヘルスケアデータ種別
      "count": {{int}},                     # 削除したヘルスケアデータ件数
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### DELETE /v1/data/{{userid}}/{{kind}}/{{oid}}

#### \[解説\]

ヘルスケアデータを削除します。
URI の {{userid}} には処理対象のユーザ ID を、{{kind}} には削除したい
ヘルスケアデータの種別を、{{oid}} には削除したいヘルスケアデータの OID 
(登録時のレスポンスデータで "rid" と表される OID) を、それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "kind": {{kind}},                     # ヘルスケアデータ種別
      "count": {{int}},                     # 削除したヘルスケアデータ件数
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
