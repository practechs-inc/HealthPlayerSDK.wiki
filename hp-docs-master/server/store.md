% REST API for HEALTHPLAYER

## アプリケーション固有データ管理 API

アプリケーションで保持したいデータの管理を行います。
データは、テーブルと、テーブルに対して、key:value 形式で保持されます。

### GET /v1/store/{{table}}

#### \[解説\]

アプリケーション固有データを取得します。
Fetch application store data.

#### \[クエリパラメタ\]

* key={{str}}
* value={{str}}
* skip={{int}}
* limit={{int}}

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
        "status": "OK",                     # API の実行結果
        "table": {{str}},                   # テーブル名
        "entries":                          # テーブル内のエントリ
        [
            {
                "rid": {{oid}},             # エントリの OID
                "key": {{str}},             # エントリのキー
                "value": {{str}},           # エントリの値
                "mtime": {{datetime}},      # 更新日時
            }, ...
        ],
        "count": {{int}},                   # エントリ数
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 404 : Not Found
* 500 : Internal Error


### POST /v1/store/{{table}}

### PUT /v1/store/{{table}}

#### \[解説\]

アプリケーション固有データを登録・更新する。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    [
        {
            "key": {{str}},                 # エントリのキー
            "value": {{str}},               # エントリの値
        }, ....
    ]

#### \[レスポンスデータ\]

    {
        "status": "OK",                     # API の実行結果
        "table": {{str}},                   # テーブル名
        "count": {{int}},                   # エントリ数
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 500 : Internal Error


### DELETE /v1/store/{{table}}

#### \[解説\]

アプリケーション固有データを削除する。

#### \[クエリパラメタ\]

* key={{str}}
* value={{str}}

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

なし。

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 500 : Internal Error


