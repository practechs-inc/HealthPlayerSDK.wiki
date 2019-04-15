% REST API for HEALTHPLAYER

## デバイス情報 API

ヘルスケアデバイスの情報を取得することができます。


### GET /v1/device

#### \[解説\]

ヘルスケアデバイスの情報を取得します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    [
      {
        "devid": {{devid}},                 # デバイスの ID
        "vendor": {{str}},                  # ベンダー名
        "model": {{str}},                   # 製品名
        "mtime": {{datetime}},              # 更新日時
      },
      ...                                   # 件数分だけ繰り返し
    ]

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
