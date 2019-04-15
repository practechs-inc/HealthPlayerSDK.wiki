% REST API for HEALTHPLAYER

## 更新情報 API

ユーザのヘルスケアデータ、および食事データに関する更新履歴を参照する機能です。
現在、HP Server で参照可能な更新履歴は、ヘルスケアデータ、ブログ、イメージ
の3種類で、作成、更新、削除のいずれかの操作がいつ行われたかを確認すること
ができます。


### GET /v1/last

#### \[解説\]

ユーザのヘルスケアデータ全般の更新履歴を取得します。

#### \[クエリパラメタ\]

    since={{datetime}}                      # 取得する履歴の開始日時
                                            # (省略時は全期間)

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "until": {{datetime}},                # 履歴の最新日時
      "count": {{int}},                     # 本レスポンスデータで返す更新履歴件数
      "entries":                            # 更新履歴エントリ
      [
        {
          "class": {{class}},               # データクラス
          "kind": {{kind}},                 # 種別 [省略可]
          "category": {{category}},         # カテゴリ [省略可]
          "device": {{devid}},              # ヘルスケアデバイス [省略可]
          "count": {{int}},                 # 更新件数 [省略可]
          "mtime": {{datetime}},            # 更新日時 [省略可]
        },
        ....                                # 件数分だけ繰り返し
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 403 : Forbidden
* 401 : Unauthorized
* 404 : Not Found


### GET /v1/last/{{class}}

#### \[解説\]

ユーザのヘルスケアデータのうち、特定のデータクラス (ユーザ情報、
ヘルスケアデータ、ブログデータ、イメージデータ、...) に関する更新履歴
を取得します。
URI の {{class}} には、そのクラスを指定します。

#### \[クエリパラメタ\]

    since={{datetime}}                      # 取得する履歴の開始日時
                                            # (省略時は全期間)

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "until": {{datetime}},                # 履歴の最終日時
      "count": {{int}},                     # 本レスポンスデータで返す更新履歴件数
      "entries":                            # 更新履歴エントリ
      [
        {
          "class": {{class}},               # データクラス
          "kind": {{kind}},                 # 種別 [省略可]
          "category": {{category}},         # カテゴリ [省略可]
          "device": {{devid}},              # デバイス [省略可]
          "count": {{int}},                 # 更新件数 [省略可]
          "mtime": {{datetime}},            # 更新日時 [省略可]
        },
        ....                                # 件数分だけ繰り返し
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 403 : Forbidden
* 401 : Unauthorized
* 404 : Not Found


### GET /v1/hist/data/{{kind}}

#### \[解説\]

特定のヘルスケアデータ種別に関する、更新履歴を取得します。
URI の {{kind}} には、ヘルスケアデータ種別を指定します。

#### \[クエリパラメタ\]

    since={{datetime}}                      # 取得する履歴の開始日時
                                            # (省略時は全期間)

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "class": {{class}}                    # データクラス
      "kind": {{kind}},                     # データ種別
      "count": {{int}},                     # 本レスポンスデータで返す更新履歴の件数
      "entries":                            # 更新履歴エントリ
      [
        {
          "op": {C|U|D},                    # "C": 登録、"U": 更新、"D": 削除
          "rid": {{oid}},                   # オブジェクト ID
          "mtime": {{datetime}},            # 更新日時
        },
        ....                                # 件数分だけ繰り返し
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 403 : Forbidden
* 401 : Unauthorized
* 404 : Not Found


### GET /v1/hist/blog/{{category}}

#### \[解説\]

ブログデータに関する、更新履歴を取得します。
URI の {{category}} には、ブログデータのカテゴリを指定します。

#### \[クエリパラメタ\]

    since={{datetime}}

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "class": {{class}}                    # データクラス
      "category": {{category}},             # カテゴリ
      "count": {{int}},                     # 本レスポンスデータで返す更新履歴の件数
      "entries":                            # 更新履歴エントリ
      [
        {
          "op": {C|U|D},                    # "C": 登録、"U": 更新、"D": 削除
          "rid": {{oid}},                   # オブジェクト ID
          "mtime": {{datetime}},            # 更新日時
        },
        ....                                # 件数分だけ繰り返し
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 403 : Forbidden
* 401 : Unauthorized
* 404 : Not Found


### GET /v1/hist/image/{{category}}

#### \[解説\]

ブログのイメージデータに関する、更新履歴を取得します。
URI の {{category}} には、イメージデータのカテゴリを指定します。

#### \[クエリパラメタ\]

    since={{datetime}}

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "class": {{class}}                    # データクラス
      "category": {{category}},             # カテゴリ
      "count": {{int}},                     # 本レスポンスデータで返す更新履歴の件数
      "entries":                            # 更新履歴エントリ
      [
        {
          "op": {C|U|D},                    # "C": 登録、"U": 更新、"D": 削除
          "rid": {{oid}},                   # オブジェクト ID
          "mtime": {{datetime}},            # 更新日時
        },
        ....                                # 件数分だけ繰り返し
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 403 : Forbidden
* 401 : Unauthorized
* 404 : Not Found
