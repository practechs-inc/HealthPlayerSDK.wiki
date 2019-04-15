% REST API for HEALTHPLAYER

## コンテンツフィード API

HP Server 上のフィードを参照するための機能です。

各フィードのチャネルに設定された、タイトルやリンクを利用することで、ユーザ
に対して Web コンテンツを提供することができます。
ユーザに提供するのが Web コンテンツとなるため、アプリの更新を行うことなく、
最新の情報を提供することが可能です。


### GET /v1/feed

#### \[解説\]

HP Server 上のフィードを参照します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "count": {{int}},                     # 本レスポンスデータで返すフィード件数
      "entries":                            # フィードエントリ
      [
        {
          "rid": {{oid}},                   # フィードの OID
          "channel": {{channel}},           # チャネル
          "title": {{str}},                 # タイトル
          "date": {{datetime}},             # 登録日時
          "order": {{int}},                 # 表示順序
          "rowspan": {{int}},               # 縦セル結合数
          "colspan": {{int}},               # 横セル結合数
          "images":                         # 画像 [省略可]
          [
            {
              "src": {{uri}},               # URI
              "alt": {{str}},               # 代替文字列 [省略可]
              "width": {{int}},             # 幅 (ピクセル数) [省略可]
              "height": {{int}},            # 高 (ピクセル数) [省略可]
              "style": {{str}},             # スタイルシート [省略可]
            },
            ...                             # 件数分だけ繰り返し
          ],
          "permi_":                         # 公開範囲情報 [省略可]
           {
             "userid": {{userid}},          # ユーザ ID
             "scope": [ {{scope}}, ... ],   # スコープ
           },
           "score": {{float}},              # スコア [省略可]
        },
        ...                                 # 件数分だけ繰り返し
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden


### GET /v1/feed/{{channel}}

#### \[解説\]

HP Server 上のフィードを参照します。
URI の {{channel}} には、チャネルを指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "count": {{int}},                     # 本レスポンスデータで返すフィード件数
      "entries":                            # フィードエントリ
      [
        {
          "rid": {{oid}},                   # フィードの OID
          "channel": {{channel}},           # チャネル
          "title": {{str}},                 # タイトル
          "date": {{datetime}},             # 登録日時
          "order": {{int}},                 # 表示順序
          "rowspan": {{int}},               # 縦セル結合数
          "colspan": {{int}},               # 横セル結合数
          "images":                         # 画像 [省略可]
          [
            {
              "src": {{uri}},               # URI
              "alt": {{str}},               # 代替文字列 [省略可]
              "width": {{int}},             # 幅 (ピクセル数) [省略可]
              "height": {{int}},            # 高 (ピクセル数) [省略可]
              "style": {{str}},             # スタイルシート [省略可]
            },
            ...                             # 件数分だけ繰り返し
          ],
          "description": {{str}},           # 説明 [省略可]
          "link": {{uri}},                  # リンク URI [省略可]
          "category": {{str}},              # カテゴリ [省略可]
          "copyright": {{str}},             # 著作権表示 [省略可]
          "language": {{str}},              # 言語 [省略可]
          "publisher": {{str}},             # 発表者 [省略可]
          "score": {{float}},               # スコア [省略可]
        },
        ...                                 # 件数分だけ繰り返し
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden


### GET /v1/content/{{oid}}

#### \[解説\]

HP Server 上のコンテンツを参照します。
URI の {{oid}} には、コンテンツのレコード ID を指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "link": {{uri}},                      # リンク URI [省略可]
      "cookies": [                          # クッキー
        {
          "name": {{str}},                  # 名
          "value": {{str}},                 # 値
          "domain": {{str}},                # ドメイン [省略可]
          "path": {{str}},                  # パス [省略可]
          "expire": {{str}},                # 有効期限 [省略可]
        },
        ...                                 # 件数分だけ繰り返し
      ]
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden

### GET /v1/servicefeed

#### \[解説\]

サービスに関連づいたフィードを取得する

サービスにログインした状態で実行する

#### \[クエリパラメタ\]

なし

#### \[リクエストデータ\]

なし

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "count": {{int}},                     # 本レスポンスデータで返すフィード件数
      "entries":                            # フィードエントリ
      [
        {
          "rid": {{oid}},                   # フィードの OID
          "channel": {{channel}},           # チャネル
          "title": {{str}},                 # タイトル
          "link": {{uri}},                  # リンク URI [省略可]
          "date": {{datetime}},             # 登録日時
          "order": {{int}},                 # 表示順序
          "rowspan": {{int}},               # 縦セル結合数
          "colspan": {{int}},               # 横セル結合数
          "images":                         # 画像 [省略可]
          [
            {
              "src": {{uri}},               # URI
              "alt": {{str}},               # 代替文字列 [省略可]
              "width": {{int}},             # 幅 (ピクセル数) [省略可]
              "height": {{int}},            # 高 (ピクセル数) [省略可]
              "style": {{str}},             # スタイルシート [省略可]
            },
            ...                             # 件数分だけ繰り返し
          ],
          "permi_":                         # 公開範囲情報 [省略可]
           {
             "userid": {{userid}},          # ユーザ ID
             "scope": [ {{scope}}, ... ],   # スコープ
           },
           "score": {{float}},              # スコア [省略可]
        },
        ...                                 # 件数分だけ繰り返し
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
